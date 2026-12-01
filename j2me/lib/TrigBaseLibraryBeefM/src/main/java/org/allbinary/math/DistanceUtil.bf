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

    public class DistanceUtil
    {
        public MathUtil mathUtil;
        public static DistanceUtil instance;

        static this()
        {
            DistanceUtil.instance = new DistanceUtil();
        }

        public this()
        {
            this.jfields_DistanceUtil();
        }

        public void jfields_DistanceUtil()
        {
            this.mathUtil = MathUtil.getInstance();
        }
    

        public static DistanceUtil getInstance()
        {
        return DistanceUtil.instance;
        }
    

        public virtual int32 getDistance(int32 x1, int32 y1, int32 x2, int32 y2)
        {
        int32 dx = x1 - x2;
        int32 dy = y1 - y2;
        return this.mathUtil.sqrt((dx * dx) + (dy * dy));
        }
    }
}

