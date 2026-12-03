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

    public class TopUBoundBounceAIFactory : ArtificialIntelligenceInterfaceFactoryInterface
    {

        public this()
        {
        }
    

        public virtual ArtificialIntelligenceInterface getInstance(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
        {
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = ((VelocityInterfaceCompositeInterface)(Object)(ownerLayerInterface));
        VelocityInterface velocityInterface = ((VelocityInterface)(Object)(velocityInterfaceCompositeInterface.getVelocityProperties()));
        int32 maxDistancePerTick = (velocityInterface.getMaxForwardVelocity() >> velocityInterface.getVelocityXBasicDecimalP().getScaledFactor());
        int32 halfWidth = ((ownerLayerInterface.getWidth() * 2) + maxDistancePerTick) + 1;
        int32 halfHeight = ((ownerLayerInterface.getHeight() * 2) + maxDistancePerTick) + 1;
        GPoint point = PointFactory.getInstance().createXY(halfWidth, halfHeight + 60);
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        Rectangle rectangle = new Rectangle(point, ((displayInfo.getLastWidth() - halfWidth) - point.getX()), ((displayInfo.getLastHeight() - halfHeight) - point.getY()));
        return new BoundBounceAI(ownerLayerInterface, gameInput, new TopULayerBounds(rectangle), new ReverseVelocityBoundsVisitor(ownerLayerInterface));
        }
    }
}

