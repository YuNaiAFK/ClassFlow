package com.hltz.classreminder;

import android.content.*;
import android.security.keystore.*;
import android.util.Base64;
import android.os.*;
import android.widget.Toast;
import java.security.*;
import java.util.*;
import javax.crypto.*;

public final class PrivateStore implements SharedPreferences {
    private static final String ALIAS="ClassFlow.local.v1", MIGRATED="localCipher.v1";
    private static final Set<String> FIELDS=new HashSet<>(Arrays.asList(
        "account","password","webOwner","portalProfile","qweather_key","courses","kb_remark","grades.v1"));
    private final SharedPreferences raw;
    private final Context app;
    private SecretKey key;
    private volatile boolean locked;
    private static PrivateStore instance;
    public static synchronized SharedPreferences get(Context c){
        if(instance==null)instance=new PrivateStore(c.getApplicationContext());
        return instance;
    }
    private PrivateStore(Context c){
        app=c;raw=c.getSharedPreferences("class_reminder",0);
        try{
            KeyStore ks=KeyStore.getInstance("AndroidKeyStore");ks.load(null);
            boolean migrated=raw.getBoolean(MIGRATED,false);
            if(ks.containsAlias(ALIAS))key=(SecretKey)ks.getKey(ALIAS,null);
            else{
                if(migrated)throw new GeneralSecurityException();
                KeyGenerator gen=KeyGenerator.getInstance("AES","AndroidKeyStore");
                gen.init(new KeyGenParameterSpec.Builder(ALIAS,KeyProperties.PURPOSE_ENCRYPT|KeyProperties.PURPOSE_DECRYPT)
                    .setBlockModes(KeyProperties.BLOCK_MODE_GCM).setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                    .setKeySize(256).build());
                key=gen.generateKey();
            }
            if(!migrated){
                Editor migration=raw.edit();
                for(String field:FIELDS){
                    String value=raw.getString(field,null);
                    if(value==null)continue;
                    String encoded=encode(field,value);
                    if(!value.equals(decode(field,encoded)))throw new GeneralSecurityException();
                    migration.putString(field,encoded);
                }
                if(!migration.putBoolean(MIGRATED,true).commit())throw new java.io.IOException();
            }
        }catch(Exception failure){lock();}
    }
    private synchronized void lock(){
        if(locked)return;
        locked=true;
        new Handler(Looper.getMainLooper()).post(()->Toast.makeText(app,"无法访问加密存储，已暂停写入。请解锁设备后重启应用，勿清除数据。",Toast.LENGTH_LONG).show());
    }
    static boolean available(){return instance==null||!instance.locked;}
    static boolean ready(Context c){
        get(c);
        if(available())return true;
        Toast.makeText(c,"本地数据暂时无法解锁，请解锁设备并重启应用。",Toast.LENGTH_LONG).show();
        return false;
    }
    private String encode(String k,String v)throws GeneralSecurityException{
        return Base64.encodeToString(LocalCipher.seal(key,k,v),Base64.NO_WRAP);
    }
    private String decode(String k,String v)throws GeneralSecurityException{
        return LocalCipher.open(key,k,Base64.decode(v,Base64.NO_WRAP));
    }
    public String getString(String k,String fallback){
        String v=raw.getString(k,null);
        if(v==null)return fallback;
        if(!FIELDS.contains(k))return v;
        if(locked)return fallback;
        try{return decode(k,v);}catch(Exception e){lock();return fallback;}
    }
    public Map<String,?> getAll(){
        Map<String,Object> map=new HashMap<>(raw.getAll());
        for(String k:FIELDS)if(map.containsKey(k))map.put(k,getString(k,null));
        return map;
    }
    public boolean contains(String k){return raw.contains(k);}
    public boolean getBoolean(String k,boolean d){return raw.getBoolean(k,d);}
    public int getInt(String k,int d){return raw.getInt(k,d);}
    public float getFloat(String k,float d){return raw.getFloat(k,d);}
    public long getLong(String k,long d){return raw.getLong(k,d);}
    public Set<String> getStringSet(String k,Set<String> d){return raw.getStringSet(k,d);}
    public void registerOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l){raw.registerOnSharedPreferenceChangeListener(l);}
    public void unregisterOnSharedPreferenceChangeListener(OnSharedPreferenceChangeListener l){raw.unregisterOnSharedPreferenceChangeListener(l);}
    public Editor edit(){
        Editor e=raw.edit();
        return new Editor(){
            public Editor putString(String k,String v){
                if(!locked)try{e.putString(k,v!=null&&FIELDS.contains(k)?encode(k,v):v);}
                catch(Exception failure){lock();}
                return this;
            }
            public Editor putBoolean(String k,boolean v){e.putBoolean(k,v);return this;}
            public Editor putInt(String k,int v){e.putInt(k,v);return this;}
            public Editor putLong(String k,long v){e.putLong(k,v);return this;}
            public Editor putFloat(String k,float v){e.putFloat(k,v);return this;}
            public Editor putStringSet(String k,Set<String> v){e.putStringSet(k,v);return this;}
            public Editor remove(String k){e.remove(k);return this;}
            public Editor clear(){e.clear().putBoolean(MIGRATED,true);return this;}
            public boolean commit(){return !locked&&e.commit();}
            public void apply(){if(!locked)e.apply();}
        };
    }
}
