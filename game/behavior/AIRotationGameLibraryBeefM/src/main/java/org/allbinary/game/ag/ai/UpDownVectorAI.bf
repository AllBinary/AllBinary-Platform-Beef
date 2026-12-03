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

    public class UpDownVectorAI : BasicAI
    {
        public BasicVelocityProperties velocityInterface;
        public int32 index;

        public void jfields_UpDownVectorAI()
        {
            this.index = 0;
        }
    

        public this(AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(ownerLayerInterface, gameInput)
        {
            this.jfields_UpDownVectorAI();
        
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = ((VelocityInterfaceCompositeInterface)(Object)(this.getOwnerLayerInterface()));
        this.velocityInterface = velocityInterfaceCompositeInterface.getVelocityProperties();
        this.velocityInterface.getVelocityYBasicDecimalP().setint(0);
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        int32 y = this.getOwnerLayerInterface().getHeight() * 270;
        if (this.index < 5)
        {
            BasicDecimal basicDecimal = this.velocityInterface.getVelocityYBasicDecimalP();
            basicDecimal.setint(0);
            basicDecimal.addint(y);
            this.index++;
        }
        else if (this.index < 10)
        {
            BasicDecimal basicDecimal = this.velocityInterface.getVelocityYBasicDecimalP();
            basicDecimal.setint(0);
            basicDecimal.subtractint(y);
            this.index++;
        }
        else
        {
            this.index = 0;
            this.processAI(allBinaryLayerManager);
        }
        }
    }
}

