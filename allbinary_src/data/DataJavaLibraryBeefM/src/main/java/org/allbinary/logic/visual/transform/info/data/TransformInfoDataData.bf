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

    public class TransformInfoDataData
    {
        public String UNCRYPTED_EXTENSION;
        public String ENCRYPTED_EXTENSION;
        public static TransformInfoDataData instance;

        static this()
        {
            TransformInfoDataData.instance = new TransformInfoDataData();
        }

        public void jfields_TransformInfoDataData()
        {
            this.UNCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().UNCRYPTED_EXTENSION;
            this.ENCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().ENCRYPTED_EXTENSION;
        }
    

        public static TransformInfoDataData getInstance()
        {
        return TransformInfoDataData.instance;
        }
    

        public this()
        {
            this.jfields_TransformInfoDataData();
        }
    }
}

