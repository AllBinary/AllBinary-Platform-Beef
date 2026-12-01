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

    public class TransformInfoObjectData
    {
        public String UNCRYPTED_EXTENSION;
        public String ENCRYPTED_EXTENSION;
        public static TransformInfoObjectData instance;

        static this()
        {
            TransformInfoObjectData.instance = new TransformInfoObjectData();
        }

        public void jfields_TransformInfoObjectData()
        {
            this.UNCRYPTED_EXTENSION = "class";
            this.ENCRYPTED_EXTENSION = "abw";
        }
    

        public static TransformInfoObjectData getInstance()
        {
        return TransformInfoObjectData.instance;
        }
    

        public this()
        {
            this.jfields_TransformInfoObjectData();
        }
    }
}

