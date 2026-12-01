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

    public class AxisMathVectorUtil
    {
        public NoDecimalTrigTable noDecimalTrigTable;
        public static AxisMathVectorUtil instance;

        static this()
        {
            AxisMathVectorUtil.instance = new AxisMathVectorUtil();
        }

        public this()
        {
            this.jfields_AxisMathVectorUtil();
        }

        public void jfields_AxisMathVectorUtil()
        {
            this.noDecimalTrigTable = NoDecimalTrigTable.getInstance();
        }
    

        public static AxisMathVectorUtil getInstance()
        {
        return AxisMathVectorUtil.instance;
        }
    

        public virtual int64 calculateX(int64 magnitude, int32 angle)
        {
        return (magnitude * this.noDecimalTrigTable.cos(angle)) / 10;
        }
    

        public virtual int64 calculateY(int64 magnitude, int32 angle)
        {
        return (magnitude * this.noDecimalTrigTable.sin(angle)) / 10;
        }
    

        public virtual int64 calculateZ(int64 magnitude, int32 otherAngle)
        {
        return (magnitude * this.noDecimalTrigTable.sin(otherAngle)) / 10;
        }
    }
}

