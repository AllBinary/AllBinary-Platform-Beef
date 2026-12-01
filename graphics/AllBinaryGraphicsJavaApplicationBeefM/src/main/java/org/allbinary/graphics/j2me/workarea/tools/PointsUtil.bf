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

    public class PointsUtil
    {
        public static PointsUtil instance;

        static this()
        {
            PointsUtil.instance = new PointsUtil();
        }

        public this()
        {
        }
    

        public static PointsUtil getInstance()
        {
        return PointsUtil.instance;
        }
    

        public virtual BasicArrayList doTransforms(BasicArrayList pointVector, Object angle, GPoint fulcrumPoint)
        {
        return VectorRotationGenerator.getInstance().getListAtAngle(fulcrumPoint.getX(), fulcrumPoint.getY(), pointVector, AngleFactory.getInstance().getAt(JR.intValue(angle)));
        }
    }
}

