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

    public class BasicHudFactory
    {
        public String DIRECTION_EXCEPTION;
        public int32 VERTICAL;
        public int32 HORIZONTAL;
        public int32 BOTTOMLEFT;
        public int32 BOTTOMRIGHT;
        public int32 TOPLEFT;
        public int32 TOPRIGHT;
        public int32 BOTTOMCENTER;
        public int32 TOPCENTER;
        public int32 ABSOLUTE;
        public static BasicHudFactory instance;

        static this()
        {
            BasicHudFactory.instance = new BasicHudFactory();
        }

        public void jfields_BasicHudFactory()
        {
            this.DIRECTION_EXCEPTION = "Only Horizontal Direction is Allowed Currently";
            this.VERTICAL = 0;
            this.HORIZONTAL = 1;
            this.BOTTOMLEFT = 0;
            this.BOTTOMRIGHT = 1;
            this.TOPLEFT = 2;
            this.TOPRIGHT = 3;
            this.BOTTOMCENTER = 4;
            this.TOPCENTER = 5;
            this.ABSOLUTE = 6;
        }
    

        public static BasicHudFactory getInstance()
        {
        return BasicHudFactory.instance;
        }
    

        public this()
        {
            this.jfields_BasicHudFactory();
        }
    }
}

