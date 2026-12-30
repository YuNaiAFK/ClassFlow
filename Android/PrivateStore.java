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
        "account","password","siteHome","vpnHome","webOwner","portalProfile","qweather_key","courses","kb_remark","grades.v1"));
    private final SharedPreferences raw;
    private final Context app;
    private SecretKey key;
    private volatile boolean locked;
    private static volatile PrivateStore instance;
    public static synchronized SharedPreferences get(Context c){
        if(instance==null)instance=new PrivateStore(c.getApplicationContext());
        return instance;
    }
    private static SharedPreferences profiles(Context c){return c.getSharedPreferences("classflow.profiles",0);}
    private PrivateStore(Context c){this(c,profiles(c).getString("active",""));}
    private PrivateStore(Context c,String suffix){
        String alias=ALIAS+suffix;
        app=c;raw=c.getSharedPreferences("class_reminder"+suffix,0);
        try{
            KeyStore ks=KeyStore.getInstance("AndroidKeyStore");ks.load(null);
            boolean migrated=raw.getBoolean(MIGRATED,false);
            if(ks.containsAlias(alias))key=(SecretKey)ks.getKey(alias,null);
            else{
                if(migrated)throw new GeneralSecurityException();
                KeyGenerator gen=KeyGenerator.getInstance("AES","AndroidKeyStore");
                gen.init(new KeyGenParameterSpec.Builder(alias,KeyProperties.PURPOSE_ENCRYPT|KeyProperties.PURPOSE_DECRYPT)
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
    private boolean readable(){
        if(locked)return false;
        for(String k:FIELDS)if(raw.contains(k)&&getString(k,null)==null)return false;
        return !locked;
    }
    static void recover(android.app.Activity a){
        if(available()||a.isFinishing()||a.isDestroyed())return;
        new android.app.AlertDialog.Builder(a).setTitle("无法读取本地数据")
            .setMessage("请先解锁设备并重试。若原密钥已失效，可保留旧数据并重新登录。新密钥无法解密旧数据。")
            .setNegativeButton("暂不处理",null)
            .setPositiveButton("重试",(d,i)->reopen(a,false))
            .setNeutralButton("重新开始",(d,i)->new android.app.AlertDialog.Builder(a)
                .setTitle("使用新的存储空间？")
                .setMessage("旧文件会保留，不会被覆盖。将退出网页登录，停止旧课表提醒，需要重新同步课表和成绩。")
                .setNegativeButton("取消",null).setPositiveButton("确认新建",(dialog,index)->reopen(a,true)).show()).show();
    }
    private static synchronized void reopen(android.app.Activity a,boolean fresh){
        if(available())return;
        Context c=a.getApplicationContext();
        String suffix=fresh?"."+UUID.randomUUID():profiles(c).getString("active","");
        PrivateStore next=new PrivateStore(c,suffix);
        if(!next.readable()){recover(a);return;}
        if(fresh){
            if(!next.raw.edit().putInt("alarmEpoch",new java.security.SecureRandom().nextInt()).commit()
                ||!profiles(c).edit().putString("active",suffix).commit()){
                Toast.makeText(a,"无法新建存储空间，请检查剩余空间",Toast.LENGTH_LONG).show();return;
            }
            Schools.clearWebSession();Feedback.clear();
        }
        WeekRefresh.fullSyncStarted();
        instance=next;
        a.recreate();
        if(fresh)ClassTimes.renew(c,true);
        else if(AccountPanel.signedIn(next))ReminderScheduler.scheduleAll(c);
    }
    private synchronized void lock(){
        if(locked)return;
        locked=true;
        new Handler(Looper.getMainLooper()).post(()->Toast.makeText(app,"无法访问加密存储，已暂停写入。请解锁设备后重试。",Toast.LENGTH_LONG).show());
    }
    static boolean available(){return instance==null||!instance.locked;}
    static boolean ready(Context c){
        get(c);
        if(available())return true;
        if(c instanceof android.app.Activity)recover((android.app.Activity)c);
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
                if(!locked)try{
                    if("courses".equals(k)&&!java.util.Objects.equals(v,getString(k,null)))
                        e.putInt("alarmEpoch",raw.getInt("alarmEpoch",0)+1);
                    e.putString(k,v!=null&&FIELDS.contains(k)?encode(k,v):v);
                }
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
