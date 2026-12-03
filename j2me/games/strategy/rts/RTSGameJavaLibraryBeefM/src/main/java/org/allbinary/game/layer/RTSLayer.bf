// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class RTSLayer : MultiPlayerGameLayer, TickableInterface, GameInputInterface, GameKeyEventSourceInterface, RTSInterface, PathFindingLayerInterface
    {
        public bool debug;
        public bool showMoreCaptionStates;
        public GameInputProcessor[] inputProcessorArray;
        public RTSLayer2LogHelper rtsLayer2LogHelper;
        public WaypointLogHelper waypointLogHelperP;
        public Waypoint2LogHelper waypoint2LogHelperP;
        public WaypointRunnableLogHelper waypointRunnableLogHelperP;
        public RTSFormInput rtsFormInput;
        public IndexedAnimation verticleBuildAnimationInterface;
        public Animation rangeAnimation;
        public Animation initRangeAnimation;
        public Animation sensorRangeAnimation;
        public Animation initSensorRangeAnimation;
        public Animation baseAnimationInterface;
        public TimeDelayHelper buildFrameTimeHelper;
        public Animation buildAnimationInterface;
        public Animation animationInterface;
        public IndexedAnimation initAnimationInterface;
        public IndexedAnimation indexedButShouldBeRotationAnimationInterface;
        public IndexedAnimation emptyAnimationInterface;
        public IndexedAnimation destroyAnimationInterface;
        public TimeDelayHelper fireTimeHelper;
        public String rootName;
        public ABHashtable hashtable;
        public int32 BUILD_VALUE;
        public GeographicMapCellPositionAreaBase geographicMapCellPositionAreaBase;
        public Health healthInterface;
        public int32 level;
        public int32 maxLevel;
        public int32 hackVerticleBuild;
        public int32 slightAngle;
        public int32 percentCompleteP;
        public bool destroyed;
        public bool selected;
        public RTSLayerUtil rtsLayerUtil;
        public LayerDistanceUtil layerDistanceUtil;
        public const int32 id = 0;
        public const int32 MAIN_INDEX = 0;
        public const int32 SECONDARY_INDEX = 1;

        public void jfields_RTSLayer()
        {
            this.debug = true;
            this.showMoreCaptionStates = this.debug;
            this.inputProcessorArray = new GameInputProcessor[InputFactory.getInstance().MAX];
            this.rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance();
            this.waypointLogHelperP = WaypointLogHelper.getInstance();
            this.waypoint2LogHelperP = Waypoint2LogHelper.getInstance();
            this.waypointRunnableLogHelperP = WaypointRunnableLogHelper.getInstance();
            this.buildFrameTimeHelper = new TimeDelayHelper(50);
            this.fireTimeHelper = new TimeDelayHelper(700);
            this.hashtable = StdUtil.getInstance().createHashtable();
            this.BUILD_VALUE = 63;
            this.healthInterface = Health.NULL_HEALTH;
            this.level = 1;
            this.maxLevel = 1;
            this.hackVerticleBuild = this.BUILD_VALUE;
            this.slightAngle = 0;
            this.destroyed = false;
            this.selected = false;
            this.rtsLayerUtil = RTSLayerUtil.getInstance();
            this.layerDistanceUtil = LayerDistanceUtil.getInstance();
        }
    

        public static RTSLayer createSimulatedInstance(RemoteInfo remoteInfo)
        {
        AnimationInterfaceFactoryInterface nullAnimationInterfaceFactoryInterface = NullAnimationFactory.getFactoryInstance();
        AnimationInterfaceFactoryInterface nullIndexedAnimationInterfaceFactoryInterface = NullIndexedAnimationFactory.getFactoryInstance();
        return new RTSLayer(RemoteInfo.REMOTE_INFO, GroupFactory.getInstance().NULL_GROUP_ARRAY, StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, Health.NULL_HEALTH, NullRTSFormInputFactory.getInstance(), nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullAnimationInterfaceFactoryInterface, nullIndexedAnimationInterfaceFactoryInterface, NullIndexedAnimationFactory.getFactoryInstance(), RectangleFactory.SINGLETON, 0, 0, new TileLayerPositionIntoViewPosition());
        }
    

        public this(RemoteInfo remoteInfo, Group[] groupInterface, String rootName, String name, Health healthInterface, RTSFormInput rtsFormInput, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, int32 x, int32 y, ViewPositionBase viewPosition) : base(remoteInfo, groupInterface, name, rectangle, viewPosition)
        {
            this.jfields_RTSLayer();
        
        this.initInputProcessors();
        this.rootName = rootName;
        this.healthInterface = healthInterface;
        this.rtsFormInput = rtsFormInput;
        this.setPosition(x, y, this.z);
        this.verticleBuildAnimationInterface = ((IndexedAnimation)(Object)(verticleBuildAnimationInterfaceFactoryInterface.getInstance(0)));
        this.buildAnimationInterface = buildAnimationInterfaceFactoryInterface.getInstance(0);
        this.baseAnimationInterface = baseAnimationInterfaceFactoryInterface.getInstance(0);
        this.emptyAnimationInterface = ((IndexedAnimation)(Object)(emptyAnimationInterfaceFactoryInterface.getInstance(0)));
        this.indexedButShouldBeRotationAnimationInterface = ((IndexedAnimation)(Object)(animationInterfaceFactoryInterface.getInstance(0)));
        this.initAnimationInterface = this.indexedButShouldBeRotationAnimationInterface;
        this.destroyAnimationInterface = ((IndexedAnimation)(Object)(proceduralAnimationInterfaceFactoryInterface.getInstanceAnimation(this.indexedButShouldBeRotationAnimationInterface)));
        Animation animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        this.rangeAnimation = animation;
        this.initRangeAnimation = animation;
        this.sensorRangeAnimation = animation;
        this.initSensorRangeAnimation = animation;
        this.animationInterface = this.initAnimationInterface;
        this.geographicMapCellPositionAreaBase = new GeographicMapCellPositionArea(this);
        }
    

        public override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        base.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(this.allBinaryGameLayerManagerP));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        TileLayerPositionIntoViewPosition viewPosition2 = ((TileLayerPositionIntoViewPosition)(Object)(this.getViewPosition()));
        viewPosition2.setTiledLayer(tiledLayer);
        this.updateWaypointBehavior(geographicMapInterface);
        }
    

        public virtual void updateWaypointBehavior(BasicGeographicMap geographicMapInterface)
        {
        this.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        }
    

        public virtual void construct(RTSPlayerLayerInterface rtsPlayerLayerInterface)
        {
        ViewPositionEventHandler.getInstance().addListener(((AllBinaryLayer)(Object)(this)));
        this.animationInterface = this.buildAnimationInterface;
        this.hackVerticleBuild = 0;
        }
    

        public virtual void select()
        {
        this.rangeAnimation = this.initRangeAnimation;
        this.sensorRangeAnimation = this.initSensorRangeAnimation;
        this.setSelected(true);
        }
    

        public virtual void deselect()
        {
        Animation animation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        this.rangeAnimation = animation;
        this.sensorRangeAnimation = animation;
        this.setSelected(false);
        }
    

        public virtual void setSelected(bool selected)
        {
        this.selected = selected;
        }
    

        public virtual bool isSelected()
        {
        return this.selected;
        }
    

        public virtual int32 getPercentComplete()
        {
        return this.percentCompleteP;
        }
    

        public virtual ScrollSelectionForm getScrollSelectionForm()
        {
        return ScrollSelectionForm.getNullScrollSelectionForm();
        }
    

        public virtual void initInputProcessors()
        {
        GameInputProcessorUtil.init(this.inputProcessorArray);
        }
    

        public virtual void processBuiltTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        this.animationInterface = this.indexedButShouldBeRotationAnimationInterface;
        }
    

        public override void processTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        {
            if (this.isCompleted())
            {
                this.processBuiltTick(allBinaryLayerManager);
            }
            else
            {
                this.build();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "processTick", e);
        }
        }
    

        public override void processInput(AllBinaryLayerManager layerManager)
        {
        }
    

        public virtual void reload()
        {
        }
    

        public virtual void onMovement(TrackingEvent trackingEvent)
        {
        }
    

        public virtual void onMovementFound(TrackingEvent trackingEvent)
        {
        }
    

        public override void paint(Graphics graphics)
        {
        base.paintFirst(graphics);
        ViewPositionBase viewPosition = this.getViewPosition();
        int32 viewX = viewPosition.getX();
        int32 viewY = viewPosition.getY();
        this.getAnimationInterface().paintXY(graphics, viewX, viewY);
        }
    

        public override void damage(int32 damage, int32 damageType)
        {
        }
    

        public virtual int32 getSourceId()
        {
        return RTSLayer.id;
        }
    

        public virtual void downgrade()
        {
        this.rtsLayerUtil.downgrade(this);
        }
    

        public virtual void upgrade()
        {
        this.rtsLayerUtil.upgrade(this);
        }
    

        public virtual bool isCompleted()
        {
        if (this.hackVerticleBuild < this.BUILD_VALUE)
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    

        public void build()
        {
        if (this.buildFrameTimeHelper.isTimeTNT())
        {
            this.animationInterface = this.buildAnimationInterface;
            this.verticleBuildAnimationInterface.nextFrame();
            this.hackVerticleBuild++;
        }
        this.percentCompleteP = (100 * this.hackVerticleBuild) / this.BUILD_VALUE;
        this.getHudPaintable().updateInfo();
        }
    

        public virtual bool isSelfUpgradeable()
        {
        return true;
        }
    

        public virtual int32 getCost()
        {
        return this.rtsLayerUtil.getCost(this);
        }
    

        public virtual int32 getDowngradeCost()
        {
        return this.rtsLayerUtil.getDowngradeCost(this);
        }
    

        public virtual int32 getUpgradeCost()
        {
        return this.rtsLayerUtil.getUpgradeCost(this);
        }
    

        public virtual bool isUpgradeable()
        {
        if (this.getLevel() < this.getMaxLevel())
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool isDowngradeable()
        {
        if (this.getLevel() > 1)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual int32 getLevel()
        {
        return this.level;
        }
    

        public virtual void setLevel(int32 level)
        {
        this.level = level;
        }
    

        public virtual Animation getVerticleBuildAnimationInterface()
        {
        return this.verticleBuildAnimationInterface;
        }
    

        public virtual Animation getAnimationInterface()
        {
        return this.animationInterface;
        }
    

        public virtual void setAnimationInterface(Animation animationInterface)
        {
        this.animationInterface = animationInterface;
        }
    

        public virtual void setTarget(PathFindingLayerInterface targetGameLayer)
        {
        int32 anotherTargetDistance = this.layerDistanceUtil.getDistance(((AllBinaryLayer)(Object)(this)), ((AllBinaryLayer)(Object)(targetGameLayer)));
        WaypointBehaviorBase waypointBehaviorBase = this.getWaypointBehavior();
        waypointBehaviorBase.setTargetWithDistance(((PathFindingLayerInterface)(Object)(targetGameLayer)), anotherTargetDistance);
        }
    

        public virtual SelectionHudPaintable createHudPaintable()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual SelectionHudPaintable getHudPaintable()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getMaxLevel()
        {
        return this.maxLevel;
        }
    

        public virtual void setMaxLevel(int32 maxLevel)
        {
        this.maxLevel = maxLevel;
        }
    

        public virtual Health getHealthInterface()
        {
        return this.healthInterface;
        }
    

        public virtual void setHealthInterface(Health healthInterface)
        {
        this.healthInterface = healthInterface;
        }
    

        public virtual RTSFormInput getRTSFormInput()
        {
        return this.rtsFormInput;
        }
    

        public override bool isDestroyed()
        {
        return this.destroyed;
        }
    

        public virtual void setDestroyed(bool destroyed)
        {
        this.destroyed = destroyed;
        if (this.isDestroyed())
        {
            DestroyedLayerProcessor.getInstance().add(this);
            ViewPositionEventHandler.getInstance().removeListener(this);
        }
        }
    

        public virtual BasicArrayList getEndGeographicMapCellPositionList()
        {
        return this.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        }
    

        public virtual GeographicMapCellPositionAreaBase getGeographicMapCellPositionArea()
        {
        return this.geographicMapCellPositionAreaBase;
        }
    

        public virtual bool shouldHandleStartSameAsEnd()
        {
        return true;
        }
    

        public virtual void handleCost(PathFindingLayerInterface ownerLayer)
        {
        }
    

        public virtual WaypointBehaviorBase getWaypointBehavior()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual PathFindingLayerInterface getParentLayer()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual RTSLayer2LogHelper getRTSLayer2LogHelper()
        {
        return this.rtsLayer2LogHelper;
        }
    

        public virtual WaypointLogHelper getWaypointLogHelper()
        {
        return this.waypointLogHelperP;
        }
    

        public virtual Waypoint2LogHelper getWaypoint2LogHelper()
        {
        return this.waypoint2LogHelperP;
        }
    

        public virtual WaypointRunnableLogHelper getWaypointRunnableLogHelper()
        {
        return this.waypointRunnableLogHelperP;
        }
    

        public virtual bool shouldAddWaypointFromBuilding()
        {
        return false;
        }
    

        public virtual CaptionAnimationHelperBase getCaptionAnimationHelper()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isShowMoreCaptionStates()
        {
        return this.showMoreCaptionStates;
        }
    

        public virtual void init(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList geographicMapCellPositionBasicArrayList)
        {
        }
    

        public virtual GeographicMapCellPosition getCurrentGeographicMapCellPosition()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual GeographicMapCellPosition getTopLeftGeographicMapCellPosition()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual BasicArrayList getMoveOutOfBuildAreaPath(GeographicMapCellPosition geographicMapCellPosition)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setClosestGeographicMapCellHistory(BasicArrayList pathsList)
        {
        }
    

        public virtual void teleportTo(GeographicMapCellPosition geographicMapCellPosition)
        {
        }
    

        public virtual void setLoad(int32 resource)
        {
        }
    

        public virtual BasicArrayList getSurroundingGeographicMapCellPositionList()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void trackTo(String reason)
        {
        }
    

        public virtual void trackToDXY(int32 dx, int32 dy)
        {
        }
    

        public virtual bool isWaypointListEmptyOrOnlyTargets()
        {
        return false;
        }
    

        public virtual TrackingEvent getTrackingEvent()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
        {
        return false;
        }
    

        public virtual void allStop()
        {
        }
    

        public static int32 getMinStaticType()
        {
        return 1;
        }
    

        public static int32 getMaxStaticType()
        {
        return 4;
        }
    

        public static bool isRTSLayer(AllBinaryLayer layerInterface)
        {
        if ((layerInterface.getType() >= RTSLayer.getMinStaticType()) && (layerInterface.getType() <= RTSLayer.getMaxStaticType()))
        {
            return true;
        }
        return false;
        }
    

        public override bool implmentsTickableInterface()
        {
        return true;
        }
    

        public override bool implmentsGameInputInterface()
        {
        return true;
        }
    

        public virtual String getRootName()
        {
        return this.rootName;
        }
    

        public virtual RotationAnimation getRotationAnimationInterface()
        {
        return ((RotationAnimation)(Object)(this.indexedButShouldBeRotationAnimationInterface));
        }
    

        public virtual void setFrame(int32 index)
        {
        this.getRotationAnimationInterface().setFrame(index);
        }
    

        public virtual void setRotationAnimationInterface(RotationAnimation rotationAnimationInterface)
        {
        this.indexedButShouldBeRotationAnimationInterface = rotationAnimationInterface;
        }
    }
}

