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

    public class AbCrypt : CryptInterface
    {
        public TsUtil tsUtil;
        public BaseSecretComposite secretComposite;
        public String algorithm;

        public void jfields_AbCrypt()
        {
            this.tsUtil = TsUtil.getInstance();
            this.secretComposite = BaseSecretComposite.NULL_SECRET_COMPOSITE;
        }
    

        public this(String algorithm)
        {
            this.jfields_AbCrypt();
        this.algorithm = algorithm;
        }
    

        public virtual void init(String keyAsString)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        {
            {
                Security.addProvider(new BouncyCastleProvider());
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.INIT, e);
            }
            int8[] key = this.tsUtil.getByteArray(keyAsString);
            KeySpec keySpec = KeySpecFactory.getInstance().getInstance(this.algorithm, key);
            SecretKeyFactory keyFactory = SecretKeyFactory.getInstance(this.algorithm);
            SecretKey secretKey = keyFactory.generateSecret(keySpec);
            Cipher cipher = Cipher.getInstance(this.algorithm);
            this.secretComposite = new SecretComposite(secretKey, cipher, key);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE("init Failed", this, commonStrings.INIT, e);
        }
        }
    

        public virtual int8[] encrypt(int8[] array)
        {
        {
            return this.secretComposite.encrypt(array);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE("Encrypt Failed", this, "encrypt", e);
            return NullUtil.getInstance().NULL_BYTE_ARRAY;
        }
        }
    

        public virtual int8[] decrypt(int8[] array)
        {
        {
            return this.secretComposite.decrypt(array);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE("decrypt Failed", this, "decrypt", e);
            return NullUtil.getInstance().NULL_BYTE_ARRAY;
        }
        }
    }
}

