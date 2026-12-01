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

    public class TransformInfoObjectConfigData
    {
        public String NAME;
        public String VARKEY;
        public String UNCRYPTED_EXTENSION;
        public String ENCRYPTED_EXTENSION;
        public static TransformInfoObjectConfigData instance;

        static this()
        {
            TransformInfoObjectConfigData.instance = new TransformInfoObjectConfigData();
        }

        public void jfields_TransformInfoObjectConfigData()
        {
            this.NAME = "OBJECTCONFIG_NAME";
            this.VARKEY = "$";
            this.UNCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().UNCRYPTED_EXTENSION;
            this.ENCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().ENCRYPTED_EXTENSION;
        }
    

        public static TransformInfoObjectConfigData getInstance()
        {
        return TransformInfoObjectConfigData.instance;
        }
    

        public this()
        {
            this.jfields_TransformInfoObjectConfigData();
        }
    }
}

