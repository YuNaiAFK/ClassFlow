package com.hltz.classreminder;

import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.util.Arrays;
import javax.crypto.*;
import javax.crypto.spec.GCMParameterSpec;

final class LocalCipher {
    private LocalCipher(){}
    static byte[] seal(SecretKey key,String field,String text)throws GeneralSecurityException{
        Cipher c=Cipher.getInstance("AES/GCM/NoPadding");
        c.init(Cipher.ENCRYPT_MODE,key);
        c.updateAAD(field.getBytes(StandardCharsets.UTF_8));
        byte[] iv=c.getIV();
        if(iv.length!=12)throw new GeneralSecurityException();
        byte[] plain=text.getBytes(StandardCharsets.UTF_8);
        try{
            byte[] sealed=c.doFinal(plain);
            byte[] data=Arrays.copyOf(iv,iv.length+sealed.length);
            System.arraycopy(sealed,0,data,iv.length,sealed.length);
            return data;
        }finally{Arrays.fill(plain,(byte)0);}
    }
    static String open(SecretKey key,String field,byte[] data)throws GeneralSecurityException{
        if(data.length<28)throw new GeneralSecurityException();
        Cipher c=Cipher.getInstance("AES/GCM/NoPadding");
        c.init(Cipher.DECRYPT_MODE,key,new GCMParameterSpec(128,data,0,12));
        c.updateAAD(field.getBytes(StandardCharsets.UTF_8));
        byte[] plain=c.doFinal(data,12,data.length-12);
        try{return new String(plain,StandardCharsets.UTF_8);}
        finally{Arrays.fill(plain,(byte)0);}
    }
}
