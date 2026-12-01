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

    public class PointFactory
    {
        public GPoint ZERO_ZERO;
        public static PointFactory instance;

        static this()
        {
            PointFactory.instance = new PointFactory();
        }

        public void jfields_PointFactory()
        {
            this.ZERO_ZERO = this.createXYZ(0, 0, 0);
        }
    

        public static PointFactory getInstance()
        {
        return PointFactory.instance;
        }
    

        public virtual void init()
        {
        }
    

        public this()
        {
            this.jfields_PointFactory();
        }
    

        public virtual GPoint createXY(int32 x, int32 y)
        {
        return new GPoint(x, y, 0);
        }
    

        public virtual GPoint createXYZ(int32 x, int32 y, int32 z)
        {
        return new GPoint(x, y, z);
        }
    }
}

