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

    public class AbCryptUtil
    {
        public StreamUtil streamUtil;
        public static AbCryptUtil instance;

        static this()
        {
            AbCryptUtil.instance = new AbCryptUtil();
        }

        public void jfields_AbCryptUtil()
        {
            this.streamUtil = StreamUtil.getInstance();
        }
    

        public static AbCryptUtil getInstance()
        {
        return AbCryptUtil.instance;
        }
    

        public this()
        {
            this.jfields_AbCryptUtil();
        }
    

        public virtual int8[] decrypt(InputStream inputStream, String key)
        {
        ByteArrayOutputStream outputStream = null;
        {
            defer
            {
            this.streamUtil.close(outputStream);
            this.streamUtil.close(inputStream);
            }
            outputStream = ((ByteArrayOutputStream)(Object)(this.streamUtil.get(inputStream, new ByteArrayOutputStream(), new int8[16384])));
            AbCrypt abCrypt = new AbCrypt(KeySpecFactory.getInstance().DESEDE);
            abCrypt.init(key);
            return abCrypt.decrypt(outputStream.toByteArray());
        }
        }
    }
}

