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

    public class ForwardData
    {
        public String PAGE;
        public String NAME;
        public String VALUE;
        public static ForwardData instance;

        static this()
        {
            ForwardData.instance = new ForwardData();
        }

        public void jfields_ForwardData()
        {
            this.PAGE = "FORWARD_PAGE";
            this.NAME = "FORWARD_NAME";
            this.VALUE = "FORWARD_VALUE";
        }
    

        public this()
        {
            this.jfields_ForwardData();
        }
    

        public static ForwardData getInstance()
        {
        return ForwardData.instance;
        }
    }
}

