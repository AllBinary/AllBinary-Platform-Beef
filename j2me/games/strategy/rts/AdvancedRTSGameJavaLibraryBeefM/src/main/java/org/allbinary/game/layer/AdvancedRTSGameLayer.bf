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

    public class AdvancedRTSGameLayer : RTSLayer, DestroyedEventListenerInterface
    {
        public ShakeAnimationListener shakeListener;
        public AllBinaryVibrationME vibration;
        public int32 duration;
        public PathFindingLayerInterface parentLayer;
        public TickableInterface waypointBehaviorBase;

        public void jfields_AdvancedRTSGameLayer()
        {
            this.parentLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
            this.waypointBehaviorBase = NullTickable.getInstance();
        }
    

        public static AdvancedRTSGameLayer createSimulated()
        {
        AnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance();
        AnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance();
        return new AdvancedRTSGameLayer(RemoteInfo.REMOTE_INFO, NullPathFindingLayer.NULL_PATH_FINDING_LAYER, AdvancedRTSProperties.createPropertiesSimulated(), GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0, new TileLayerPositionIntoViewPosition());
        }
    

        public this(RemoteInfo remoteInfo, PathFindingLayerInterface parentLayer, AdvancedRTSProperties advancedRTSProperties, Group[] groupInterface, String rootName, String name, Health healthInterface, RTSFormInput rtsFormInput, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int32 x, int32 y, ViewPositionBase viewPosition) : base(remoteInfo, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
        {
            this.jfields_AdvancedRTSGameLayer();
        
        this.setVisible(false);
        this.setWaypointBehavior(new WaypointBehaviorBase());
        this.shakeListener = advancedRTSProperties.shakeListener;
        this.vibration = advancedRTSProperties.vibration;
        this.duration = advancedRTSProperties.duration;
        this.setParentLayer(parentLayer);
        }
    

        public override void updateWaypointBehavior(BasicGeographicMap geographicMapInterface)
        {
        base.updateWaypointBehavior(geographicMapInterface);
        this.getWaypointBehavior().getWaypoint().setAllBinaryGameLayerManager(this.allBinaryGameLayerManagerP);
        }
    

        public virtual void initVisibility(RTSPlayerLayerInterface rtsPlayerLayerInterface)
        {
        AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = ((AdvancedRTSPlayerLayerInterface)(Object)(rtsPlayerLayerInterface));
        if (advancedRTSPlayerLayerInterface.isLocalPlayer() || (JR.same(advancedRTSPlayerLayerInterface.getGameType(), GameTypeFactory.getInstance().BOT)))
        {
            this.setVisible(true);
        }
        else
        {
            this.setVisible(false);
        }
        }
    

        public override void construct(RTSPlayerLayerInterface rtsPlayerLayerInterface)
        {
        base.construct(rtsPlayerLayerInterface);
        this.initVisibility(rtsPlayerLayerInterface);
        BuildingEventHandler.getInstance().addListenerInterface(this.getWaypointBehavior().getWaypoint());
        }
    

        public override void setDestroyed(bool destroyed)
        {
        base.setDestroyed(destroyed);
        if (this.isDestroyed())
        {
            BuildingEventHandler.getInstance().removeListener(this.getWaypointBehavior().getWaypoint());
            BuildingEventHandler.getInstance().removeListener(this);
            DestroyedEventHandler.getInstance().addListener(this);
            RTSLayerUtil.getInstance().destroyAndClear(this.getWaypointBehavior().getOwnedWaypointList());
        }
        }
    

        public override PathFindingLayerInterface getParentLayer()
        {
        return this.parentLayer;
        }
    

        public virtual void setParentLayer(PathFindingLayerInterface parentLayer)
        {
        this.parentLayer = parentLayer;
        }
    

        public override WaypointBehaviorBase getWaypointBehavior()
        {
        return ((WaypointBehaviorBase)(Object)(this.waypointBehaviorBase));
        }
    

        public virtual void setWaypointBehavior(WaypointBehaviorBase unitWaypointHelper)
        {
        this.waypointBehaviorBase = unitWaypointHelper;
        }
    

        public override WaypointLogHelper getWaypointLogHelper()
        {
        return this.waypointLogHelperP;
        }
    

        public override Waypoint2LogHelper getWaypoint2LogHelper()
        {
        return this.waypoint2LogHelperP;
        }
    

        public override WaypointRunnableLogHelper getWaypointRunnableLogHelper()
        {
        return this.waypointRunnableLogHelperP;
        }
    

        public override bool shouldAddWaypointFromBuilding()
        {
        if (!JR.same(this.parentLayer, NullPathFindingLayer.NULL_PATH_FINDING_LAYER))
        {
            AdvancedRTSGameLayer parentAdvancedRTSGameLayer = ((AdvancedRTSGameLayer)(Object)(this.parentLayer));
            if (parentAdvancedRTSGameLayer.getType() != 1)
            {
                return true;
            }
        }
        return false;
        }
    

        public override bool isWaypointListEmptyOrOnlyTargets()
        {
        if (this.getType() != 1)
        {
            return true;
        }
        return false;
        }
    

        public override bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
        {
        GeographicMapCellPosition geographicMapCellPosition = this.getCurrentGeographicMapCellPosition();
        Direction buildingDirection = GeographicMapDirectionUtil.getInstance().getDirectionFromCellPositionToAdjacentCellPosition(geographicMapCellPosition, cellPosition);
        AngleInfo angleInfo = this.getRotationAnimationInterface().getAngleInfoP();
        int32 angle = FrameUtil.getInstance().adjustAngleToFrameAngle(angleInfo.getAngle() + 90);
        GameKeyEventFactory gameKeyEventFactory = GameKeyEventFactory.getInstance();
        if (JR.same(buildingDirection, DirectionFactory.getInstance().UP))
        {
            this.rtsLayer2LogHelper.buildingAbove(this);
            if ((angle > 180) && (angle < 360))
            {
                this.rtsLayer2LogHelper.buildingChaseLeft(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                if (angle <= 190)
                {
                    return true;
                }
            }
            else
            {
                this.rtsLayer2LogHelper.buildingChaseRight(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                if (angle >= 170)
                {
                    return true;
                }
            }
        }
        else if (JR.same(buildingDirection, DirectionFactory.getInstance().DOWN))
        {
            this.rtsLayer2LogHelper.buildingDown(this);
            if ((angle > 180) && (angle < 360))
            {
                this.rtsLayer2LogHelper.buildingChaseLeft(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                if (angle > 315)
                {
                    return true;
                }
            }
            else
            {
                this.rtsLayer2LogHelper.buildingChaseRight(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                if (angle < 45)
                {
                    return true;
                }
            }
        }
        else if (JR.same(buildingDirection, DirectionFactory.getInstance().LEFT))
        {
            this.rtsLayer2LogHelper.buildingLeft();
            if ((angle > 90) && (angle < 270))
            {
                this.rtsLayer2LogHelper.buildingChaseDown(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                if (angle < 135)
                {
                    return true;
                }
            }
            else
            {
                this.rtsLayer2LogHelper.buildingChaseUp(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                if (angle > 45)
                {
                    return true;
                }
            }
        }
        else if (JR.same(buildingDirection, DirectionFactory.getInstance().RIGHT))
        {
            this.rtsLayer2LogHelper.buildingRight();
            if ((angle > 90) && (angle < 270))
            {
                this.rtsLayer2LogHelper.buildingChaseDown(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                if (angle > 225)
                {
                    return true;
                }
            }
            else
            {
                this.rtsLayer2LogHelper.buildingChaseUp(this, angle);
                this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                if ((angle < 315) && (angle > 180))
                {
                    return true;
                }
            }
        }
        else
        {
            return true;
        }
        return false;
        }
    

        public override BasicArrayList getSurroundingGeographicMapCellPositionList()
        {
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(this.allBinaryGameLayerManagerP));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
        }
    

        public override void setSelected(bool selected)
        {
        base.setSelected(selected);
        if (this.debug)
        {
            if (selected)
            {
                this.waypointLogHelperP = WaypointSelectedLogHelper.getInstance();
                this.waypoint2LogHelperP = Waypoint2SelectedLogHelper.getInstance();
                this.waypointRunnableLogHelperP = WaypointRunnableSelectedLogHelper.getInstance();
            }
            else
            {
                this.waypointLogHelperP = WaypointLogHelper.getInstance();
                this.waypoint2LogHelperP = Waypoint2LogHelper.getInstance();
                this.waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance();
            }
        }
        }
    

        public override void onDestroyed(DestroyedEvent destroyedEvent)
        {
        {
            AllBinaryLayer layerInterface = destroyedEvent.getLayerInterface();
            if (JR.same(layerInterface, this))
            {
                DestroyedEventHandler.getInstance().removeListener(this);
                WaypointBase waypoint = ((WaypointBase)(Object)(this.getWaypointBehavior().getWaypoint()));
                waypoint.reset();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onDestroyed", e);
        }
        }
    }
}

