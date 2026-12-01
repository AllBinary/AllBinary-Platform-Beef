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

    public class KeySpecFactory
    {
        public String DES;
        public String DESEDE;
        public String BLOWFISH;
        public static KeySpecFactory instance;

        static this()
        {
            KeySpecFactory.instance = new KeySpecFactory();
        }

        public void jfields_KeySpecFactory()
        {
            this.DES = "DES";
            this.DESEDE = "DESede";
            this.BLOWFISH = "Blowfish";
        }
    

        public static KeySpecFactory getInstance()
        {
        return KeySpecFactory.instance;
        }
    

        public this()
        {
            this.jfields_KeySpecFactory();
        }
    

        public virtual KeySpec getInstance(String algorithm, int8[] keyData)
        {
        {
            TsUtil tsUtil = TsUtil.getInstance();
            if (tsUtil.compareTo(algorithm, this.DES) == 0)
            {
                return new DESKeySpec(keyData);
            }
            else if (tsUtil.compareTo(algorithm, this.DESEDE) == 0)
            {
                return new DESedeKeySpec(keyData);
            }
            else
            {
                { JR.Throw(new JRuntimeException()); return default; }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.putOE(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            { JR.Throw(new JRuntimeException()); return default; }
        }
        }
    }
}

