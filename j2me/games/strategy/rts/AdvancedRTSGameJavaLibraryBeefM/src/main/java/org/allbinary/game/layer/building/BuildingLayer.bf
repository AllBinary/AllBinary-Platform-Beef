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

    public class BuildingLayer : AdvancedRTSGameLayer, RotationAnimationInterfaceCompositeInterface, TrackingEventListenerInterface
    {
        public int32 buildingLevelCost;
        public int32 productivity;
        public int32 efficiency;
        public int32 efficiencyPerLevel;
        public TrackingEvent trackingEvent;
        public DamageFloaters damageFloaters;
        public Paintable damageFloatersPaintableInterface;
        public Paintable healthBar;
        public ABHashtable pathsHashtable;
        public bool local;
        public TimeDelayHelper timeDelayHelper;

        public void jfields_BuildingLayer()
        {
            this.timeDelayHelper = new TimeDelayHelper(3000);
        }
    

        public static BuildingLayer createSimulated()
        {
        AnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance();
        AnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance();
        return new BuildingLayer(RemoteInfo.REMOTE_INFO, SimulatedBuildingPropertiesFactory.getInstance(), AdvancedRTSProperties.createPropertiesSimulated(), GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0);
        }
    

        public this(RemoteInfo remoteInfo, BuildingPropertiesFactory buildingPropertiesFactory, AdvancedRTSProperties advancedRTSProperties, Group[] groupInterface, String rootName, String name, Health healthInterface, RTSFormInput rtsFormInput, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int32 x, int32 y) : base(remoteInfo, NullPathFindingLayer.NULL_PATH_FINDING_LAYER, advancedRTSProperties, groupInterface, rootName, name, healthInterface, rtsFormInput, animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, new TileLayerPositionIntoViewPosition())
        {
            this.jfields_BuildingLayer();
        
        this.setCollidableInferface(new CollidableRTSBehavior(true));
        this.getWaypointBehavior().setWaypoint(new Waypoint(this, SelectSound.getInstance()));
        this.damageFloaters = buildingPropertiesFactory.getDamageFloaters(this);
        this.damageFloatersPaintableInterface = buildingPropertiesFactory.damageFloatersPaintableInterface;
        this.healthBar = buildingPropertiesFactory.getHealthBar(this);
        this.pathsHashtable = buildingPropertiesFactory.getHashtable();
        this.setMaxLevel(30);
        this.setProductivity(1);
        this.setEfficiency(this.calculateEfficiency());
        this.efficiencyPerLevel = buildingPropertiesFactory.getEfficiencyPerLevel(this);
        this.efficiency = this.efficiencyPerLevel;
        this.generateMoveOutOfBuildAreaPaths();
        this.trackingEvent = buildingPropertiesFactory.getTrackingEvent(this);
        }
    

        public override void initVisibility(RTSPlayerLayerInterface rtsPlayerLayerInterface)
        {
        AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = ((AdvancedRTSPlayerLayerInterface)(Object)(rtsPlayerLayerInterface));
        if (advancedRTSPlayerLayerInterface.isLocalPlayer())
        {
            this.local = true;
            this.addVisibility();
        }
        else
        {
            this.local = false;
        }
        base.initVisibility(rtsPlayerLayerInterface);
        }
    

        public override void construct(RTSPlayerLayerInterface rtsPlayerLayerInterface)
        {
        base.construct(rtsPlayerLayerInterface);
        TrackingEventHandler.getInstance().addListenerInterface(this);
        }
    

        public override void onMovement(TrackingEvent trackingEvent)
        {
        {
            AdvancedRTSGameLayer layerInterface = ((AdvancedRTSGameLayer)(Object)(trackingEvent.getLayerInterface()));
            if (layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0])
            {
                layerInterface.onMovementFound(this.trackingEvent);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMovement", e);
        }
        }
    

        public override void processBuiltTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        if (this.getHealthInterface().isDamaged())
        {
            this.setAnimationInterface(this.destroyAnimationInterface);
        }
        if (!(this.getHealthInterface().isAlive()))
        {
            if (this.isReadyForExplosion())
            {
                int32 currentFrame = this.destroyAnimationInterface.getFrame();
                int32 size = this.destroyAnimationInterface.getSize() - 1;
                if ((currentFrame == size) && (!(this.timeDelayHelper.isTimeTNT())))
                {
                    if (!(this.getHealthInterface().isAlive()))
                    {
                        this.setDestroyed(true);
                    }
                }
                else
                {
                    this.destroyAnimationInterface.nextFrame();
                }
            }
            else
            {
                this.setAnimationInterface(this.destroyAnimationInterface);
                SecondaryPlayerQueueFactory.getInstance().add(ExplosionBasicSound.getInstance());
                this.shakeListener.onSmallShakeEvent();
                this.vibration.vibrate(this.duration, 0, 0);
                this.timeDelayHelper.setStartTimeTNT();
                this.setReadyForExplosion(true);
            }
        }
        else
        {
            base.processBuiltTick(allBinaryLayerManager);
        }
        this.indexedButShouldBeRotationAnimationInterface.nextFrame();
        }
    

        public int32 calculateEfficiency()
        {
        return this.efficiencyPerLevel;
        }
    

        public override int32 getCost()
        {
        int64 total = RTSLayerUtil.getInstance().getCostExponential(((int64)((this.getLevel() * this.getBuildingLevelCost()))));
        return ((int32)(total));
        }
    

        public override int32 getDowngradeCost()
        {
        int64 downgradeCost = RTSLayerUtil.getInstance().getCostExponential(((int64)(((this.getLevel() - 1) * this.getBuildingLevelCost()))));
        this.logUtil.putF(JR.cat("Cost: ", JR.str(downgradeCost)), this, "getDowngradeCost");
        return ((((int32)(downgradeCost))) * 9) / 10;
        }
    

        public override int32 getUpgradeCost()
        {
        int64 upgradeCost = RTSLayerUtil.getInstance().getCostExponential(((int64)(((this.getLevel() + 1) * this.getBuildingLevelCost()))));
        return ((int32)(upgradeCost));
        }
    

        public override void downgrade()
        {
        base.downgrade();
        this.setProductivity(this.getProductivity() - 1);
        this.setEfficiency(this.getEfficiency() - this.calculateEfficiency());
        this.getHealthInterface().setMaxHealth(this.getHealthInterface().getMaxHealth() - ((this.getLevel() + 1) * 100));
        }
    

        public override void upgrade()
        {
        base.upgrade();
        this.setProductivity(this.getProductivity() + 1);
        this.setEfficiency(this.getEfficiency() + this.calculateEfficiency());
        this.getHealthInterface().setMaxHealth(this.getHealthInterface().getMaxHealth() + (this.getLevel() * 100));
        }
    

        public int32 getBuildingLevelCost()
        {
        return this.buildingLevelCost;
        }
    

        public virtual void setBuildingLevelCost(int32 buildingLevelCost)
        {
        this.buildingLevelCost = buildingLevelCost;
        }
    

        public virtual int32 getProductivity()
        {
        return this.productivity;
        }
    

        public virtual void setProductivity(int32 productivity)
        {
        this.productivity = productivity;
        }
    

        public virtual int32 getEfficiency()
        {
        return this.efficiency;
        }
    

        public virtual void setEfficiency(int32 efficiency)
        {
        this.efficiency = efficiency;
        }
    

        public void generateMoveOutOfBuildAreaPaths()
        {
        BasicArrayList occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        BasicArrayList surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
        Direction NO_DIRECTION = DirectionFactory.getInstance().NO_DIRECTION;
        GeographicMapDirectionUtil geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance();
        BasicArrayList pathsList = null;
        GeographicMapCellPosition occupyGeographicMapCellPosition = null;
        GeographicMapCellPosition surroundGeographicMapCellPosition = null;
        BasicArrayList list = null;
        for (int32 index2 = occupyList.size() - 1; index2 >= 0; index2--)
        {
            pathsList = new BasicArrayListD();
            occupyGeographicMapCellPosition = ((GeographicMapCellPosition)(Object)(occupyList.get(index2)));
            for (int32 index = surroundList.size() - 1; index >= 0; index--)
            {
                surroundGeographicMapCellPosition = ((GeographicMapCellPosition)(Object)(surroundList.get(index)));
                if (!JR.same(geographicMapDirectionUtil.getEightDirectionFromCellPositionToAdjacentCellPosition(surroundGeographicMapCellPosition, occupyGeographicMapCellPosition), NO_DIRECTION))
                {
                    list = new BasicArrayListS(1);
                    list.add(surroundGeographicMapCellPosition);
                    pathsList.add(list);
                }
            }
            this.pathsHashtable.put(occupyGeographicMapCellPosition, pathsList);
        }
        }
    

        public override BasicArrayList getMoveOutOfBuildAreaPath(GeographicMapCellPosition geographicMapCellPosition)
        {
        BasicArrayList pathsList = ((BasicArrayList)(Object)(this.pathsHashtable.get(geographicMapCellPosition)));
        return pathsList;
        }
    

        public override BasicArrayList getEndGeographicMapCellPositionList()
        {
        return this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
        }
    

        public override bool shouldHandleStartSameAsEnd()
        {
        return false;
        }
    

        public override void paint(Graphics graphics)
        {
        if (this.isVisible())
        {
            base.paint(graphics);
            this.damageFloatersPaintableInterface.paint(graphics);
            this.healthBar.paint(graphics);
        }
        }
    

        public override void damage(int32 damage, int32 damageType)
        {
        base.damage(damage, damageType);
        this.damageFloaters.add(damage);
        if (damage > 0)
        {
            this.getHealthInterface().damage(damage);
        }
        }
    

        public override int32 getDamage(int32 damageType)
        {
        return 0;
        }
    

        public virtual void addVisibility()
        {
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea = this.geographicMapCellPositionAreaBase;
        BasicArrayList occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton.getInstance().addStationaryCellPositions(occupyList);
        BasicArrayList surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton.getInstance().addStationaryCellPositions(surroundList);
        }
    

        public virtual void removeVisibility()
        {
        BasicArrayList occupyList = this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton.getInstance().removeStationaryCellPositions(occupyList);
        BasicArrayList surroundList = this.geographicMapCellPositionAreaBase.getSurroundingGeographicMapCellPositionList();
        VisibleCellPositionsSingleton.getInstance().removeStationaryCellPositions(surroundList);
        }
    

        public override void setDestroyed(bool destroyed)
        {
        base.setDestroyed(destroyed);
        if (this.isDestroyed())
        {
            DropCellPositionHistory.getInstance().removeAll(this);
            TrackingEventHandler.getInstance().removeListener(this);
            if (this.local)
            {
                this.removeVisibility();
            }
            if (!(this.getHealthInterface().isAlive()))
            {
                int32 damage = this.getHealthInterface().getMaxHealth();
                if (damage > 10)
                {
                    SecondaryPlayerQueueFactory.getInstance().add(ExplosionBasicSound.getInstance());
                    if (damage < 100)
                    {
                        this.shakeListener.onSmallShakeEvent();
                        this.vibration.vibrate(this.duration, 0, 0);
                    }
                    else if (damage < 1000)
                    {
                        this.shakeListener.onMediumShakeEvent();
                        this.vibration.vibrate(this.duration * 2, 0, 0);
                    }
                    else if (damage < 3000)
                    {
                        this.shakeListener.onLargeShakeEvent();
                        this.vibration.vibrate(this.duration * 4, 0, 0);
                    }
                }
            }
        }
        }
    

        public override SelectionHudPaintable createHudPaintable()
        {
        BuildingInfoHudPaintable buildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance();
        buildingInfoHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        buildingInfoHudPaintable.setRtsLayer(this);
        return buildingInfoHudPaintable;
        }
    

        public override SelectionHudPaintable getHudPaintable()
        {
        BuildingInfoHudPaintable buildingInfoHudPaintable = BuildingInfoHudPaintable.getInstance();
        return buildingInfoHudPaintable;
        }
    

        public override int32 getType()
        {
        return BuildingLayer.getStaticType();
        }
    

        public static int32 getStaticType()
        {
        return 2;
        }
    

        public override RotationAnimation getRotationAnimationInterface()
        {
        return base.getRotationAnimationInterface();
        }
    

        public override void setFrame(int32 index)
        {
        base.setFrame(index);
        }
    }
}

