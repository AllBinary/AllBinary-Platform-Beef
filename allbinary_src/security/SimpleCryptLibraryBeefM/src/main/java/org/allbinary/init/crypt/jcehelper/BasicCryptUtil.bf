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

    public class BasicCryptUtil
    {
        public LogUtil logUtil;
        public TsUtil tsUtil;
        public String XML_START;
        public static BasicCryptUtil instance;

        static this()
        {
            BasicCryptUtil.instance = new BasicCryptUtil();
        }

        public this()
        {
            this.jfields_BasicCryptUtil();
        }

        public void jfields_BasicCryptUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.tsUtil = TsUtil.getInstance();
            this.XML_START = "<?xml";
        }
    

        public static BasicCryptUtil getInstance()
        {
        return BasicCryptUtil.instance;
        }
    

        public virtual InputStream getDecryptedInputStream(InputStream inputStream, CryptInterface cryptInterface)
        {
        ByteArrayOutputStream buffer = new ByteArrayOutputStream();
        int32 ch = 0;
        while (true)
        {
            ch = inputStream.read();
            if (ch == (-1))
            {
                break;
            }
            buffer.write(ch);
        }
        int8[] decrypted = cryptInterface.decrypt(buffer.toByteArray());
        String decryptedString = JString.newString(decrypted);
        int32 index = JString.indexOf(decryptedString, this.XML_START);
        if (index > 0)
        {
            decryptedString = JString.substring(decryptedString, index);
        }
        return new ByteArrayInputStream(this.tsUtil.getByteArray(decryptedString));
        }
    }
}

