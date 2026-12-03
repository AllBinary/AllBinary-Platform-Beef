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

    public class LurchRotationAI : LurchAI
    {
        public IndexedAnimation rotationAnimationInterface;
    

        public this(AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(ownerLayerInterface, gameInput)
        {
        
        RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = ((RotationAnimationInterfaceCompositeInterface)(Object)(this.getOwnerLayerInterface()));
        this.rotationAnimationInterface = rotationAnimationInterfaceCompositeInterface.getRotationAnimationInterface();
        this.update();
        }
    

        public override void reverse()
        {
        base.reverse();
        this.update();
        }
    

        public void update()
        {
        if (this.currentRelativeAngle == 0)
        {
            RotationAnimationInterface rotationAnimationInterface = ((RotationAnimationInterface)(Object)(this.rotationAnimationInterface));
            AngleIncrementInfo angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo();
            RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = ((RotationAnimationInterfaceCompositeInterface)(Object)(this.getOwnerLayerInterface()));
            rotationAnimationInterfaceCompositeInterface.setFrame(angleIncrementInfo.RIGHT_FRAME.intValue());
        }
        else if (this.currentRelativeAngle == 180)
        {
            RotationAnimationInterface rotationAnimationInterface = ((RotationAnimationInterface)(Object)(this.rotationAnimationInterface));
            AngleIncrementInfo angleIncrementInfo = rotationAnimationInterface.getAngleInfoP().getAngleIncrementInfo();
            RotationAnimationInterfaceCompositeInterface rotationAnimationInterfaceCompositeInterface = ((RotationAnimationInterfaceCompositeInterface)(Object)(this.getOwnerLayerInterface()));
            rotationAnimationInterfaceCompositeInterface.setFrame(angleIncrementInfo.LEFT_FRAME.intValue());
        }
        }
    }
}

