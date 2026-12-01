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

    public class TransformInfoData
    {
        public String PARENT;
        public String MAPPED;
        public String NAME;
        public String DESCRIPTION;
        public String CATEGORY;
        public String OBJECTFILENAME;
        public String OBJECT;
        public String OBJECTCONFIGFILENAME;
        public String OBJECTCONFIG;
        public String TEMPLATEFILENAME;
        public String TEMPLATE;
        public String DATAFILENAME;
        public String DATA;
        public String LABEL;
        public String OWNER;
        public String PARTIAL;
        public static TransformInfoData instance;

        static this()
        {
            TransformInfoData.instance = new TransformInfoData();
        }

        public void jfields_TransformInfoData()
        {
            this.PARENT = "TRANSFORM_INFO_PARENT";
            this.MAPPED = "TRANSFORM_INFO_MAPPED";
            this.NAME = "TRANSFORM_INFO_NAME";
            this.DESCRIPTION = "TRANSFORM_INFO_DESCRIPTION";
            this.CATEGORY = "TRANSFORM_INFO_CATEGORY";
            this.OBJECTFILENAME = "TRANSFORM_INFO_OBJECTFILENAME";
            this.OBJECT = "TRANSFORM_INFO_OBJECT";
            this.OBJECTCONFIGFILENAME = "TRANSFORM_INFO_OBJECTCONFIGFILENAME";
            this.OBJECTCONFIG = "TRANSFORM_INFO_OBJECTCONFIG";
            this.TEMPLATEFILENAME = "TRANSFORM_INFO_TEMPLATEFILENAME";
            this.TEMPLATE = "TRANSFORM_INFO_TEMPLATE";
            this.DATAFILENAME = "TRANSFORM_INFO_DATAFILENAME";
            this.DATA = "TRANSFORM_INFO_DATA";
            this.LABEL = "TRANSFORM_INFO_LABEL";
            this.OWNER = JR.cat("OWNER_", JR.str(this.NAME));
            this.PARTIAL = JR.cat("PARTIAL_", JR.str(this.NAME));
        }
    

        public static TransformInfoData getInstance()
        {
        return TransformInfoData.instance;
        }
    

        public this()
        {
            this.jfields_TransformInfoData();
        }
    }
}

