package com.hltz.classreminder;
import android.content.*;
import android.database.*;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.provider.OpenableColumns;
import java.io.*;

public final class UpdateProvider extends ContentProvider {
    static final String TYPE="application/vnd.android.package-archive";
    public boolean onCreate(){return true;}
    private File file(Uri uri){
        String name=uri.getLastPathSegment();
        if(uri.getPathSegments().size()!=1 || !name.matches("update-[0-9]+[.][0-9]+[.][0-9]+[.]apk"))
            throw new SecurityException();
        return new File(getContext().getCacheDir(),name);
    }
    public String getType(Uri uri){return TYPE;}
    public ParcelFileDescriptor openFile(Uri uri,String mode)throws FileNotFoundException{
        if(!"r".equals(mode))throw new SecurityException();
        return ParcelFileDescriptor.open(file(uri),ParcelFileDescriptor.MODE_READ_ONLY);
    }
    public Cursor query(Uri uri,String[] cols,String where,String[] args,String order){
        File f=file(uri);
        if(cols==null)cols=new String[]{OpenableColumns.DISPLAY_NAME,OpenableColumns.SIZE};
        MatrixCursor cursor=new MatrixCursor(cols);
        MatrixCursor.RowBuilder row=cursor.newRow();
        for(String col:cols){
            if(OpenableColumns.SIZE.equals(col))row.add(f.length());
            else if(OpenableColumns.DISPLAY_NAME.equals(col))row.add(f.getName());
            else row.add(null);
        }
        return cursor;
    }
    public Uri insert(Uri u,ContentValues v){throw new UnsupportedOperationException();}
    public int delete(Uri u,String w,String[] a){throw new UnsupportedOperationException();}
    public int update(Uri u,ContentValues v,String w,String[] a){throw new UnsupportedOperationException();}
}
