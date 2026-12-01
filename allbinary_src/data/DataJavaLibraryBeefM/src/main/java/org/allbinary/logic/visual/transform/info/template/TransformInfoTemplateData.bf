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

    public class TransformInfoTemplateData
    {
        public String UNCRYPTED_EXTENSION;
        public String ENCRYPTED_EXTENSION;
        public static TransformInfoTemplateData instance;

        static this()
        {
            TransformInfoTemplateData.instance = new TransformInfoTemplateData();
        }

        public void jfields_TransformInfoTemplateData()
        {
            this.UNCRYPTED_EXTENSION = "xsl";
            this.ENCRYPTED_EXTENSION = "abv";
        }
    

        public static TransformInfoTemplateData getInstance()
        {
        return TransformInfoTemplateData.instance;
        }
    

        public this()
        {
            this.jfields_TransformInfoTemplateData();
        }
    }
}

