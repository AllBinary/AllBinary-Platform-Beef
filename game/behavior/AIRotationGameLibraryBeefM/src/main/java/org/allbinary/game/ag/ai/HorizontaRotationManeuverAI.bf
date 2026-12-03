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

    public class HorizontaRotationManeuverAI : BasicAI, ArtificialIntelligenceTransitionInterface
    {
        public CircularIndexUtil circularIndexUtil;
        public int32 currentSpeedDivisor;
        public IndexedAnimation rotationAnimationInterface;
        public BasicVelocityProperties baseVelocityInterface;
        public VelocityInterface velocityInterface;

        public void jfields_HorizontaRotationManeuverAI()
        {
            this.circularIndexUtil = CircularIndexUtil.createInstanceAt(10, JInteger.MAX_VALUE);
            this.currentSpeedDivisor = 5;
        }
    

        public this(AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(ownerLayerInterface, gameInput)
        {
            this.jfields_HorizontaRotationManeuverAI();
        
        RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = ((RotationAnimationInterfaceCompositeInterface)(Object)(this.getOwnerLayerInterface()));
        this.rotationAnimationInterface = rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface();
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = ((VelocityInterfaceCompositeInterface)(Object)(this.getOwnerLayerInterface()));
        this.baseVelocityInterface = velocityInterfaceCompositeInterface.getVelocityProperties();
        this.velocityInterface = ((VelocityInterface)(Object)(this.baseVelocityInterface));
        RotationAnimationInterface rotationAnimationInterface = ((RotationAnimationInterface)(Object)(this.rotationAnimationInterface));
        AngleIncrementInfo angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo();
        rotationAnimationInterfaceCompositeInterface.setFrame(angleIncrementInfo.RIGHT_FRAME.intValue());
        }
    

        public virtual void transition()
        {
        RotationAnimationInterface rotationAnimationInterface = ((RotationAnimationInterface)(Object)(this.rotationAnimationInterface));
        AngleIncrementInfo angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo();
        RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = ((RotationAnimationInterfaceCompositeInterface)(Object)(this.getOwnerLayerInterface()));
        rotationAnimationInterfaceCompositeInterface.setFrame(angleIncrementInfo.RIGHT_FRAME.intValue());
        AllBinaryLayer allbinaryLayer = this.getOwnerLayerInterface();
        allbinaryLayer.setPosition(allbinaryLayer.getXP(), 1, allbinaryLayer.getZP());
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        RotationAnimationInterface rotationAnimationInterface = (((RotationAnimationInterface)(Object)(this.rotationAnimationInterface)));
        AngleIncrementInfo angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo();
        int32 frame = this.rotationAnimationInterface.getFrame();
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        if (((ownerLayerInterface.getXP() - ownerLayerInterface.getWidth()) <= 0) && (frame == angleIncrementInfo.LEFT_FRAME.intValue()))
        {
            this.reverse();
            this.drop();
        }
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if (((ownerLayerInterface.getX2() + ownerLayerInterface.getWidth()) > displayInfo.getLastWidth()) && (frame == angleIncrementInfo.RIGHT_FRAME.intValue()))
        {
            this.reverse();
            this.accelerate();
            this.drop();
        }
        int32 index = this.circularIndexUtil.getIndex();
        if (((index % this.currentSpeedDivisor) == 0) && ((index % 2) == 0))
        {
            base.processKeyAI(Canvas.UP);
            this.velocityInterface.limitMaxXYVelocity(this.velocityInterface.getMaxForwardVelocity() / this.currentSpeedDivisor);
        }
        this.circularIndexUtil.next();
        if (frame == angleIncrementInfo.LEFT_FRAME.intValue())
        {
            base.processKeyAI(Canvas.KEY_NUM0);
        }
        else if (frame == angleIncrementInfo.RIGHT_FRAME.intValue())
        {
            base.processKeyAI(Canvas.KEY_POUND);
        }
        }
    

        public virtual void reverse()
        {
        RotationAnimationInterface rotationAnimationInterface = ((RotationAnimationInterface)(Object)(this.rotationAnimationInterface));
        AngleIncrementInfo angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo();
        int32 frame = this.rotationAnimationInterface.getFrame();
        if (frame == angleIncrementInfo.LEFT_FRAME.intValue())
        {
            RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = ((RotationAnimationInterfaceCompositeInterface)(Object)(this.getOwnerLayerInterface()));
            rotationAnimationInterfaceCompositeInterface.setFrame(angleIncrementInfo.RIGHT_FRAME.intValue());
            this.baseVelocityInterface.zero();
        }
        else if (frame == angleIncrementInfo.RIGHT_FRAME.intValue())
        {
            RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = ((RotationAnimationInterfaceCompositeInterface)(Object)(this.getOwnerLayerInterface()));
            rotationAnimationInterfaceCompositeInterface.setFrame(angleIncrementInfo.LEFT_FRAME.intValue());
            this.baseVelocityInterface.zero();
        }
        }
    

        public void accelerate()
        {
        if (this.currentSpeedDivisor > 1)
        {
            this.currentSpeedDivisor--;
        }
        }
    

        public void drop()
        {
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        int32 y = ownerLayerInterface.getYP();
        if ((ownerLayerInterface.getY2() + ownerLayerInterface.getHeight()) > displayInfo.getLastHeight())
        {
            y = 0;
        }
        else
        {
            y += (ownerLayerInterface.getHeight() + 1);
        }
        ownerLayerInterface.setPosition(ownerLayerInterface.getXP(), y, ownerLayerInterface.getZP());
        }
    

        public override int32 getId()
        {
        return ArtificialIntelligence.AI_ID;
        }
    }
}

