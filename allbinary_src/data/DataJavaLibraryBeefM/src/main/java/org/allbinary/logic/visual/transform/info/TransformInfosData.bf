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

    public class TransformInfosData
    {
        public String NAME;
        public String GROUP;
        public String ALL;
        public String PREVIEW;
        public String SMALL_PREVIEW;
        public static TransformInfosData instance;

        static this()
        {
            TransformInfosData.instance = new TransformInfosData();
        }

        public void jfields_TransformInfosData()
        {
            this.NAME = "TRANSFORM_INFOS_NAME";
            this.GROUP = "TRANSFORM_INFOS_GROUP";
            this.ALL = "TRANSFORM_INFOS_ALL";
            this.PREVIEW = "TRANSFORM_INFOS_PREVIEW";
            this.SMALL_PREVIEW = "TRANSFORM_INFOS_SMALL_PREVIEW";
        }
    

        public this()
        {
            this.jfields_TransformInfosData();
        }
    

        public static TransformInfosData getInstance()
        {
        return TransformInfosData.instance;
        }
    }
}

