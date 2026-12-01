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

    public class PositionStrings
    {
        public String X;
        public String Y;
        public String X_LABEL;
        public String Y_LABEL;
        public String Z_LABEL;
        public String DX_LABEL;
        public String DY_LABEL;
        public String DZ_LABEL;
        public static PositionStrings instance;

        static this()
        {
            PositionStrings.instance = new PositionStrings();
        }

        public this()
        {
            this.jfields_PositionStrings();
        }

        public void jfields_PositionStrings()
        {
            this.X = "x";
            this.Y = "y";
            this.X_LABEL = "x: ";
            this.Y_LABEL = "y: ";
            this.Z_LABEL = "z: ";
            this.DX_LABEL = "dx: ";
            this.DY_LABEL = "dy: ";
            this.DZ_LABEL = "dz: ";
        }
    

        public static PositionStrings getInstance()
        {
        return PositionStrings.instance;
        }
    }
}

