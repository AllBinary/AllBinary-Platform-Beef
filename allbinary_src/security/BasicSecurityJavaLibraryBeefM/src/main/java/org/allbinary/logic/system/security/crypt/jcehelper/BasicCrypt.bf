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

    public class BasicCrypt : CryptInterface
    {
        public ByteUtil byteUtil;
        public int8[] key;

        public void jfields_BasicCrypt()
        {
            this.byteUtil = ByteUtil.getInstance();
        }
    

        public this(String keyAsString)
        {
            this.jfields_BasicCrypt();
        int8[] key = NullUtil.getInstance().NULL_BYTE_ARRAY;
        {
            key = TsUtil.getInstance().getByteArray(keyAsString);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, "AbCrypt(alg,key)", e);
        }
        this.key = key;
        }
    

        public virtual int8[] encrypt(int8[] array)
        {
        {
            return this.mutilate(array);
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
            return this.mutilate(array);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE("decrypt Failed", this, "decrypt", e);
            return NullUtil.getInstance().NULL_BYTE_ARRAY;
        }
        }
    

        public virtual int8[] mutilate(int8[] array)
        {
            var array = array;
        int8 value = 0;
        for (int32 index = 0; index < ((int32)this.key.Count); index++)
        {
            value = this.key[index];
            array = this.byteUtil.xor(array, value);
        }
        return array;
        }
    }
}

