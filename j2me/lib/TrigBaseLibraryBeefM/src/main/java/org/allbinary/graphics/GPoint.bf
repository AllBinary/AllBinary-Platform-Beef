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

    public class GPoint
    {
        public int32 x;
        public int32 y;
        public int32 z;
        public const String POINT_LABEL = "Point: ";
    

        public static GPoint getInstance(GPoint point)
        {
        return new GPoint(point.getX(), point.getY(), point.getZ());
        }
    

        public this(int32 x, int32 y, int32 z)
        {
        this.x = x;
        this.y = y;
        this.z = z;
        }
    

        public virtual int32 getX()
        {
        return this.x;
        }
    

        public virtual int32 getY()
        {
        return this.y;
        }
    

        public virtual int32 getZ()
        {
        return this.z;
        }
    

        public virtual int32 getRawX()
        {
        return this.x;
        }
    

        public virtual int32 getRawY()
        {
        return this.y;
        }
    

        public virtual int32 getRawZ()
        {
        return this.z;
        }
    

        public override String toString()
        {
        return GPoint.toStringStatic(this.getX(), this.getY(), this.getZ());
        }
    

        public static String toStringStatic(int32 x, int32 y, int32 z)
        {
        StringMaker stringBuffer = new StringMaker();
        PositionStrings positionStrings = PositionStrings.getInstance();
        stringBuffer.append_(GPoint.POINT_LABEL);
        stringBuffer.append_(positionStrings.X_LABEL);
        stringBuffer.appendint(x);
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(positionStrings.Y_LABEL);
        stringBuffer.appendint(y);
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(positionStrings.Z_LABEL);
        stringBuffer.appendint(z);
        return JR.toString(stringBuffer);
        }
    }
}

