// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class SecretComposite : BaseSecretComposite
    {
        public ByteUtil byteUtil;
        public Cipher cipher;
        public SecretKey secretKey;
        public int8[] key;

        public void jfields_SecretComposite()
        {
            this.byteUtil = ByteUtil.getInstance();
        }
    

        public this(SecretKey secretKey, Cipher cipher, int8[] key)
        {
            this.jfields_SecretComposite();
        this.secretKey = secretKey;
        this.cipher = cipher;
        this.key = key;
        }
    

        public override int8[] encrypt(int8[] array)
        {
            var array = array;
        array = this.mutilate(array);
        this.cipher.init(Cipher.ENCRYPT_MODE, this.secretKey);
        return this.cipher.doFinal(array);
        }
    

        public override int8[] decrypt(int8[] array)
        {
        this.cipher.init(Cipher.DECRYPT_MODE, this.secretKey);
        return this.mutilate(this.cipher.doFinal(array));
        }
    

        public int8[] mutilate(int8[] array)
        {
            var array = array;
        for (int32 index = 0; index < ((int32)this.key.Count); index++)
        {
            int8 value = this.key[index];
            if ((value < 8) && (value > 0))
            {
                array = this.byteUtil.xorByte(array, ((int32)(value)));
            }
        }
        return array;
        }
    }
}

