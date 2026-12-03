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

    public class StopAtEdgeAI : BasicAI
    {
    

        public this(AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(ownerLayerInterface, gameInput)
        {
        
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = (((VelocityInterfaceCompositeInterface)(Object)(ownerLayerInterface)));
        BasicVelocityProperties velocityProperties = velocityInterfaceCompositeInterface.getVelocityProperties();
        int32 x = ownerLayerInterface.getXP();
        int32 y = ownerLayerInterface.getYP();
        int32 x2 = ownerLayerInterface.getX2();
        int32 y2 = ownerLayerInterface.getY2();
        int32 width = ownerLayerInterface.getWidth();
        int32 height = ownerLayerInterface.getHeight();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if ((x2 + velocityProperties.getVelocityXBasicDecimalP().getScaled()) > displayInfo.getLastWidth())
        {
            ownerLayerInterface.setPosition(displayInfo.getLastWidth() - width, y, ownerLayerInterface.getZP());
            velocityProperties.getVelocityYBasicDecimalP().setint(0);
        }
        if ((y2 + velocityProperties.getVelocityYBasicDecimalP().getScaled()) > displayInfo.getLastHeight())
        {
            ownerLayerInterface.setPosition(x, displayInfo.getLastHeight() - height, ownerLayerInterface.getZP());
            velocityProperties.getVelocityXBasicDecimalP().setint(0);
        }
        if ((x + velocityProperties.getVelocityXBasicDecimalP().getScaled()) < 0)
        {
            ownerLayerInterface.setPosition(0, y, ownerLayerInterface.getZP());
            velocityProperties.getVelocityYBasicDecimalP().setint(0);
        }
        if ((y + velocityProperties.getVelocityYBasicDecimalP().getScaled()) < 0)
        {
            ownerLayerInterface.setPosition(x, 0, ownerLayerInterface.getZP());
            velocityProperties.getVelocityXBasicDecimalP().setint(0);
        }
        }
    }
}

