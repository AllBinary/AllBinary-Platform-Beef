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

    public class BodyData
    {
        public String NAME;
        public String VIEWNAMEKEY;
        public int32 MIN;
        public static BodyData instance;

        static this()
        {
            BodyData.instance = new BodyData();
        }

        public void jfields_BodyData()
        {
            this.NAME = "BODY_NAME";
            this.VIEWNAMEKEY = "Body";
            this.MIN = 0;
        }
    

        public this()
        {
            this.jfields_BodyData();
        }
    

        public static BodyData getInstance()
        {
        return BodyData.instance;
        }
    }
}

