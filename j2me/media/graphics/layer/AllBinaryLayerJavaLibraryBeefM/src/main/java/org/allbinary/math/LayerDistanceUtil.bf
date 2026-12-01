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

    public class LayerDistanceUtil
    {
        public MathUtil mathUtil;
        public static LayerDistanceUtil instance;

        static this()
        {
            LayerDistanceUtil.instance = new LayerDistanceUtil();
        }

        public this()
        {
            this.jfields_LayerDistanceUtil();
        }

        public void jfields_LayerDistanceUtil()
        {
            this.mathUtil = MathUtil.getInstance();
        }
    

        public static LayerDistanceUtil getInstance()
        {
        return LayerDistanceUtil.instance;
        }
    

        public virtual int32 getDistance(AllBinaryLayer layerInterface, AllBinaryLayer layerInterface2)
        {
        int32 dx = (layerInterface.getXP() + layerInterface.getHalfWidth()) - (layerInterface2.getXP() + layerInterface2.getHalfWidth());
        int32 dy = (layerInterface.getYP() + layerInterface.getHalfHeight()) - (layerInterface2.getYP() + layerInterface2.getHalfHeight());
        return this.mathUtil.sqrt((dx * dx) + (dy * dy));
        }
    

        public virtual int32 getDistance3D(AllBinaryLayer layerInterface, AllBinaryLayer layerInterface2)
        {
        int32 dx = (layerInterface.getXP() + layerInterface.getHalfWidth()) - (layerInterface2.getXP() + layerInterface2.getHalfWidth());
        int32 dy = (layerInterface.getYP() + layerInterface.getHalfHeight()) - (layerInterface2.getYP() + layerInterface2.getHalfHeight());
        int32 dz = (layerInterface.getZP() + layerInterface.getHalfDepth()) - (layerInterface2.getZP() + layerInterface2.getHalfDepth());
        return this.mathUtil.sqrt(((dx * dx) + (dy * dy)) + (dz * dz));
        }
    

        public virtual int32 getDistanceAt(AllBinaryLayer layerInterface, GPoint point)
        {
        int32 dx = layerInterface.getXP() - point.getX();
        int32 dy = layerInterface.getYP() - point.getY();
        return this.mathUtil.sqrt((dx * dx) + (dy * dy));
        }
    }
}

