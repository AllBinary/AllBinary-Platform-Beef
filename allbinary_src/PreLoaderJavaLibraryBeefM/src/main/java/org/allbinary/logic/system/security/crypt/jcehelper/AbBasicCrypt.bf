// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
// 
// By agreeing to this license you and any business entity you represent are
// legally bound to the AllBinary Open License Version 1 legal agreement.
// 
// You may obtain the AllBinary Open License Version 1 legal agreement from
// AllBinary or the root directory of AllBinary's AllBinary Platform repository.
// 
// Created By: Travis Berthelot
//  
namespace AllBinary
{

    public class AbBasicCrypt : CryptInterface
    {
        public Cipher cipher;
        public SecretKey secretKey;
        public String algorithm;
        public int8[] key;
    

        public this(String algorithm, String key)
        {
        {
            this.algorithm = algorithm;
            this.key = JString.getBytes(key);
            this.init();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, "AbCrypt(alg,key)", e);
        }
        }
    

        public void init()
        {
        {
            Provider sunJce = new SunJCE();
            Security.addProvider(sunJce);
            KeySpec keySpec = KeySpecFactory.getInstance().getInstance(this.algorithm, this.key);
            SecretKeyFactory keyFactory = SecretKeyFactory.getInstance(this.algorithm);
            this.secretKey = keyFactory.generateSecret(keySpec);
            this.cipher = Cipher.getInstance(this.algorithm);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE("init Failed", this, commonStrings.INIT, e);
        }
        }
    

        public virtual int8[] encrypt(int8[] array)
        {
        {
            this.cipher.init(Cipher.ENCRYPT_MODE, this.secretKey);
            int8[] ivArray = this.secretKey.getEncoded();
            int8[] encrypted = this.cipher.doFinal(array);
            int8[] result = new int8[((int32)ivArray.Count) + ((int32)encrypted.Count)];
            PreLogUtil.put(JR.cat("ivArray Length: ", JR.str(((int32)ivArray.Count))), this, "encrypt");
            for (int32 index = 0; index < ((int32)ivArray.Count); index++)
            {
                result[index] = ivArray[index];
            }
            for (int32 index = 0; index < ((int32)encrypted.Count); index++)
            {
                result[index + ((int32)ivArray.Count)] = encrypted[index];
            }
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE("Encrypt Failed", this, "encrypt", e);
            return null;
        }
        }
    

        public virtual int8[] decrypt(int8[] array)
        {
        {
            this.cipher.init(Cipher.DECRYPT_MODE, this.secretKey);
            int8[] ivArray = new int8[8];
            for (int32 index = 0; index < 8; index++)
            {
                ivArray[index] = array[index];
            }
            PreLogUtil.put(JR.cat("ivArray Length: ", JR.str(((int32)ivArray.Count))), this, "encrypt");
            int8[] result = new int8[((int32)array.Count) - ((int32)ivArray.Count)];
            for (int32 index = ((int32)ivArray.Count); index < ((int32)array.Count); index++)
            {
                result[index - ((int32)ivArray.Count)] = array[index];
            }
            int8[] decrypted = this.cipher.doFinal(result);
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE("decrypt Failed", this, "decrypt", e);
            return null;
        }
        }
    }
}

