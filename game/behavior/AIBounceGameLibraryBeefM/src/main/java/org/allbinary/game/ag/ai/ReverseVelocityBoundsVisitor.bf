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

    public class ReverseVelocityBoundsVisitor : BoundsVisitorInterface
    {
        public LogUtil logUtil;
        public VelocityInterface velocityInterface;
        public LayerInterface layerInterface;

        public void jfields_ReverseVelocityBoundsVisitor()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(LayerInterface layerInterface)
        {
            this.jfields_ReverseVelocityBoundsVisitor();
        this.layerInterface = layerInterface;
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = ((VelocityInterfaceCompositeInterface)(Object)(layerInterface));
        this.velocityInterface = ((VelocityInterface)(Object)(velocityInterfaceCompositeInterface.getVelocityProperties()));
        }
    

        public virtual int32 getX()
        {
        return this.layerInterface.getXP();
        }
    

        public virtual int32 getY()
        {
        return this.layerInterface.getYP();
        }
    

        public virtual void minX()
        {
        if (this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled() < 0)
        {
            this.velocityInterface.getVelocityXBasicDecimalP().multiplyint(-1);
        }
        }
    

        public virtual void maxX()
        {
        if (this.velocityInterface.getVelocityXBasicDecimalP().getUnscaled() > 0)
        {
            this.velocityInterface.getVelocityXBasicDecimalP().multiplyint(-1);
        }
        }
    

        public virtual void minY()
        {
        if (this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled() < 0)
        {
            this.velocityInterface.getVelocityYBasicDecimalP().multiplyint(-1);
        }
        }
    

        public virtual void maxY()
        {
        if (this.velocityInterface.getVelocityYBasicDecimalP().getUnscaled() > 0)
        {
            this.velocityInterface.getVelocityYBasicDecimalP().multiplyint(-1);
        }
        }
    }
}

