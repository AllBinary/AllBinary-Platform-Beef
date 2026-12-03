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

    public class ScrollOverAllowOutsideAtEndAI : BasicAI
    {
    

        public this(AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(ownerLayerInterface, gameInput)
        {
        
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        int32 x = ownerLayerInterface.getXP();
        int32 y = ownerLayerInterface.getYP();
        int32 width = ownerLayerInterface.getWidth();
        int32 height = ownerLayerInterface.getHeight();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if (x > displayInfo.getLastWidth())
        {
            ownerLayerInterface.setPosition(-((width)), y, ownerLayerInterface.getZP());
        }
        if (y > displayInfo.getLastHeight())
        {
            ownerLayerInterface.setPosition(x, -((height)), ownerLayerInterface.getZP());
        }
        if (x < (-((width))))
        {
            ownerLayerInterface.setPosition(displayInfo.getLastWidth() + width, y, ownerLayerInterface.getZP());
        }
        if (y < (-((height))))
        {
            ownerLayerInterface.setPosition(x, displayInfo.getLastHeight() + height, ownerLayerInterface.getZP());
        }
        }
    }
}

