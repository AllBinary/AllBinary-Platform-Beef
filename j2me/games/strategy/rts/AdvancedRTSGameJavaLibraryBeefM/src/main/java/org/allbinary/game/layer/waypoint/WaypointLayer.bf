// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class WaypointLayer : AdvancedRTSGameLayer
    {
    

        public this(RemoteInfo remoteInfo, PathFindingLayerInterface parentLayer, Group[] groupInterface, String rootName, String name, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int32 x, int32 y) : base(remoteInfo, parentLayer, AdvancedRTSProperties.createProperties(), groupInterface, rootName, name, new Health(1000), NullRTSFormInputFactory.getInstance(), animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, new TileLayerPositionIntoViewPosition())
        {
        
        this.setCollidableInferface(new CollidableWaypointBehavior(true));
        this.getWaypointBehavior().setWaypoint(new Waypoint(this, AttackSound.getInstance()));
        this.setAnimationInterface(this.indexedButShouldBeRotationAnimationInterface);
        }
    

        public override void construct(RTSPlayerLayerInterface rtsPlayerLayerInterface)
        {
        this.percentCompleteP = 100;
        this.initVisibility(rtsPlayerLayerInterface);
        }
    

        public override void paint(Graphics graphics)
        {
        if (this.isVisible())
        {
            base.paint(graphics);
        }
        }
    

        public override void processTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        {
            this.indexedButShouldBeRotationAnimationInterface.nextFrame();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "processTick", e);
        }
        }
    

        public override void damage(int32 damage, int32 damageType)
        {
        }
    

        public override int32 getDamage(int32 damageType)
        {
        return 0;
        }
    

        public override void setDestroyed(bool destroyed)
        {
        base.setDestroyed(destroyed);
        if (this.isDestroyed())
        {
            WaypointCellPositionHistory.getInstance().removeLayer(this);
        }
        }
    

        public override int32 getType()
        {
        return WaypointLayer.getStaticType();
        }
    

        public static int32 getStaticType()
        {
        return 4;
        }
    

        public override bool isSelfUpgradeable()
        {
        return false;
        }
    }
}

