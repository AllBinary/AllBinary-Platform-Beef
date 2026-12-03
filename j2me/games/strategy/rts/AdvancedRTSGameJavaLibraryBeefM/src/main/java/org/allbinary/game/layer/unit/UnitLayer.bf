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

    public class UnitLayer : AdvancedRTSGameLayer, BuildingEventListenerInterface, TrackingEventListenerInterface
    {
        public BasicColorFactory basicColorFactory;
        public GroupCommonFactory groupCommonFactory;
        public LayerPartialCellPositionsUtil layerPartialCellPositionsUtil;
        public LayerDistanceUtil layerDistanceUtil;
        public AngleFactory angleFactory;
        public CellPositionFactory cellPositionFactory;
        public int16 maxResourceLoad;
        public VehicleProperties vehicleProperties;
        public BasicDecimal accelerationBasicDecimal;
        public BasicDecimal decelerationBasicDecimal;
        public TrackingEvent trackingEvent;
        public DamageFloaters damageFloaters;
        public Paintable damageFloatersPaintableInterface;
        public Paintable healthBar;
        public Sound moveSoundInterface;
        public RotationAnimation initResourceAnimation;
        public IndexedAnimation resourceAnimation;
        public PathAnimation initPathAnimation;
        public Animation pathAnimation;
        public CaptionAnimationHelperBase captionAnimationHelper;
        public RotationAnimation decalAnimation;
        public LayerInterfaceFactoryInterface waypointLayerInterfaceFactoryInterface;
        public int32 resourceLoad;
        public int32 weaponRange;
        public RTSLayerLogHelper rtsLogHelper;
        public RotationAnimation rotationAnimationInterfaceP;
        public NamedAngle movementAngle;
        public GeographicMapCellPosition steeringInsideGeographicMapCellPosition;
        public BasicArrayList sensorGeographicMapCellPositionList;
        public CapitalEvent CAPITAL_EVENT;
        public static BasicArrayList partialPositionList;
        public const int32 SENSOR_RANGE_MULTIPLIER = 6;
        public const String MOVE = "Moving";

        static this()
        {
            UnitLayer.partialPositionList = new BasicArrayListS(4);
        }

        public void jfields_UnitLayer()
        {
            this.basicColorFactory = BasicColorFactory.getInstance();
            this.groupCommonFactory = GroupCommonFactory.getInstance();
            this.layerPartialCellPositionsUtil = LayerPartialCellPositionsUtil.getInstance();
            this.layerDistanceUtil = LayerDistanceUtil.getInstance();
            this.angleFactory = AngleFactory.getInstance();
            this.cellPositionFactory = CellPositionFactory.getInstance();
            this.accelerationBasicDecimal = new BasicDecimal(1600);
            this.decelerationBasicDecimal = new BasicDecimal(-1000);
            this.resourceAnimation = ((IndexedAnimation)(Object)(NullIndexedAnimationFactory.getFactoryInstance().getInstance(0)));
            this.pathAnimation = NullAnimationFactory.getFactoryInstance().getInstance(0);
            this.captionAnimationHelper = new CaptionAnimationHelper(FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(LayerCaptionResources.getInstance().RESOURCE).getInstance(0), -23, -25, 6, 0);
            this.resourceLoad = 0;
            this.rtsLogHelper = RTSLayerLogHelper.getInstance();
            this.movementAngle = this.angleFactory.NOT_ANGLE;
            this.steeringInsideGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            this.sensorGeographicMapCellPositionList = new BasicArrayListD();
            this.CAPITAL_EVENT = new CapitalEvent(this);
        }
    

        public this(RemoteInfo remoteInfo, PathFindingLayerInterface parentLayer, AdvancedRTSProperties advancedRTSProperties, Group[] groupInterface, String rootName, String name, VehicleProperties vehicleProperties, Health healthInterface, Object maxResourceLoad, Sound moveSoundInterface, LayerInterfaceFactoryInterface waypointLayerInterfaceFactoryInterface, AnimationInterfaceFactoryInterface animationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface emptyAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface baseAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface buildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface verticleBuildAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface decalAnimationInterfaceFactoryInterface, AnimationInterfaceFactoryInterface resourceAnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface proceduralAnimationInterfaceFactoryInterface, Rectangle rectangle, Direction direction, int32 x, int32 y, int32 z, ViewPositionBase viewPosition) : base(remoteInfo, parentLayer, advancedRTSProperties, groupInterface, rootName, name, healthInterface, new WaypointRTSFormInput(groupInterface, true), animationInterfaceFactoryInterface, emptyAnimationInterfaceFactoryInterface, baseAnimationInterfaceFactoryInterface, buildAnimationInterfaceFactoryInterface, verticleBuildAnimationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, viewPosition)
        {
            this.jfields_UnitLayer();
        
        this.setCollidableInferface(new CollidableUnitBehavior(true));
        this.waypointLayerInterfaceFactoryInterface = waypointLayerInterfaceFactoryInterface;
        this.maxResourceLoad = JR.shortValue(maxResourceLoad);
        this.moveSoundInterface = moveSoundInterface;
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().DAMAGE_FLOATERS))
        {
            this.damageFloaters = new PtsDamageFloaters(this);
            this.damageFloatersPaintableInterface = this.damageFloaters;
        }
        else
        {
            this.damageFloatersPaintableInterface = NullPaintable.getInstance();
            this.damageFloaters = new DamageFloaters();
        }
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().HEALTH_BARS))
        {
            this.healthBar = new HealthBar(this, this.getHealthInterface(), new HealthBarTwodAnimation(((AllBinaryLayer)(Object)(this)), BasicHudFactory.getInstance().BOTTOMLEFT), -1);
        }
        else
        {
            this.healthBar = NullPaintable.getInstance();
        }
        this.decalAnimation = ((RotationAnimation)(Object)(decalAnimationInterfaceFactoryInterface.getInstance(0)));
        this.initResourceAnimation = ((RotationAnimation)(Object)(resourceAnimationInterfaceFactoryInterface.getInstance(0)));
        this.initResourceAnimation.setFrameByDirection(direction);
        this.decalAnimation.setFrameByDirection(direction);
        this.rotationAnimationInterfaceP = ((RotationAnimation)(Object)(this.indexedButShouldBeRotationAnimationInterface));
        this.rotationAnimationInterfaceP.setFrameByDirection(direction);
        this.setMaxLevel(12);
        this.vehicleProperties = vehicleProperties;
        this.trackingEvent = new TrackingEvent(this);
        this.initPathAnimation = new PathAnimation(this, LinePathRelativeAnimation.getInstance());
        }
    

        public override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        base.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        this.initPathAnimation.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        }
    

        public override void updateWaypointBehavior(BasicGeographicMap geographicMapInterface)
        {
        ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        hashtable.put(this.groupCommonFactory.ID, this.getGroupInterface());
        hashtable.put(Layer.ID, this);
        hashtable.put(AllBinaryGameLayerManager.ID, this.allBinaryGameLayerManagerP);
        this.setWaypointBehavior(new UnitWaypointBehavior2(this, ((AdvancedRTSGameLayer)(Object)(this.waypointLayerInterfaceFactoryInterface.getNextInstance(hashtable, this.x, this.y, this.z)))));
        Features features = Features.getInstance();
        WaypointBase waypoint = ((J2MEUtil.isHTML()) ? (new MultipassNoCacheWaypoint(this, AttackSound.getInstance())) : (new NoCacheWaypoint(this, AttackSound.getInstance())));
        this.getWaypointBehavior().setWaypoint(waypoint);
        base.updateWaypointBehavior(geographicMapInterface);
        this.initRangeHack();
        }
    

        public override void construct(RTSPlayerLayerInterface rtsPlayerLayerInterface)
        {
        base.construct(rtsPlayerLayerInterface);
        TrackingEventHandler.getInstance().addListenerInterface(this);
        WaypointEventHandlerFactory.getInstance(this.getGroupInterface()[0]).addListenerInterface(this.getUnitWaypointBehavior());
        BuildingEventHandler.getInstance().addListenerInterface(this);
        this.getUnitWaypointBehavior().setCurrentPathGeographicMapCellPosition(this.getCurrentGeographicMapCellPosition());
        this.updateSensorGeographicMapCellPositionList();
        this.getUnitWaypointBehavior().setLastPathGeographicMapCellPosition(this.getUnitWaypointBehavior().getCurrentPathGeographicMapCellPosition());
        }
    

        public virtual void updateSensorGeographicMapCellPositionList()
        {
        if (VisibleCellPositionsSingleton.getInstance().shouldProcess())
        {
            GeographicMapCellPosition currentGeographicMapCellPosition = this.getCurrentGeographicMapCellPosition();
            this.sensorGeographicMapCellPositionList.clear();
            this.sensorGeographicMapCellPositionList.add(currentGeographicMapCellPosition);
            int32 sensorRange = this.weaponRange * UnitLayer.SENSOR_RANGE_MULTIPLIER;
            GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(this.allBinaryGameLayerManagerP));
            BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
            int32 totalCells = (sensorRange / tiledLayer.getCellHeight()) / 2;
            BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
            int32 column = currentGeographicMapCellPosition.getColumn();
            int32 row = currentGeographicMapCellPosition.getRow();
            int32 lastColumn = column + totalCells;
            int32 lastRow = row + totalCells;
            if (lastColumn > tiledLayer.getColumns())
            {
                lastColumn = tiledLayer.getColumns();
            }
            if (lastRow > tiledLayer.getRows())
            {
                lastRow = tiledLayer.getRows();
            }
            int32 firstColumn = column - totalCells;
            int32 firstRow = row - totalCells;
            if (firstColumn < 0)
            {
                firstColumn = 0;
            }
            if (firstRow < 0)
            {
                firstRow = 0;
            }
            for (int32 index = lastColumn - 1; index >= firstColumn; index--)
            {
                for (int32 index2 = lastRow - 1; index2 >= firstRow; index2--)
                {
                    GeographicMapCellPosition geographicMapCellPosition = geographicMapCellPositionFactory.getAt(index, index2);
                    if (!(this.sensorGeographicMapCellPositionList.contains(geographicMapCellPosition)))
                    {
                        this.sensorGeographicMapCellPositionList.add(geographicMapCellPosition);
                    }
                }
            }
        }
        }
    

        public virtual BasicArrayList getSensorGeographicMapCellPositionList()
        {
        return this.sensorGeographicMapCellPositionList;
        }
    

        public override void select()
        {
        this.pathAnimation = this.initPathAnimation;
        base.select();
        }
    

        public override void deselect()
        {
        this.pathAnimation = NullAnimationFactory.getFactoryInstance().getInstance(0);
        base.deselect();
        }
    

        public override void setSelected(bool selected)
        {
        base.setSelected(selected);
        if (selected)
        {
            if (this.debug)
            {
                this.rtsLogHelper = RTSLayerSelectedLogHelper.getInstance();
            }
            this.rtsLayer2LogHelper = RTSLayer2SelectedLogHelper.getInstance();
        }
        else
        {
            if (this.debug)
            {
                this.rtsLogHelper = RTSLayerLogHelper.getInstance();
            }
            this.rtsLayer2LogHelper = RTSLayer2LogHelper.getInstance();
        }
        }
    

        public override void setClosestGeographicMapCellHistory(BasicArrayList pathsList)
        {
        this.rtsLogHelper.setClosestGeographicMapCellHistory(this, pathsList);
        int32 closestIndex = -1;
        int32 shortestDistance = JInteger.MAX_VALUE;
        int32 currentDistance = JInteger.MAX_VALUE;
        for (int32 index = pathsList.size() - 1; index >= 0; index--)
        {
            BasicArrayList geographicMapCellPositionBasicArrayList = ((BasicArrayList)(Object)(pathsList.get(index)));
            GeographicMapCellPosition geographicMapCellPosition = ((GeographicMapCellPosition)(Object)(geographicMapCellPositionBasicArrayList.get(geographicMapCellPositionBasicArrayList.size() - 1)));
            currentDistance = this.layerDistanceUtil.getDistanceAt(this, geographicMapCellPosition.getMidPoint());
            if (currentDistance < shortestDistance)
            {
                shortestDistance = currentDistance;
                closestIndex = index;
            }
        }
        if (closestIndex >= 0)
        {
            BasicArrayList geographicMapCellPositionBasicArrayList = ((BasicArrayList)(Object)(pathsList.get(closestIndex)));
            GeographicMapCellPosition geographicMapCellPosition = ((GeographicMapCellPosition)(Object)(geographicMapCellPositionBasicArrayList.get(0)));
            this.teleportTo(geographicMapCellPosition);
        }
        }
    

        public override void init(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList geographicMapCellPositionBasicArrayList)
        {
        geographicMapCellHistory.trackAll(geographicMapCellPositionBasicArrayList);
        }
    

        public override void onMovement(TrackingEvent trackingEvent)
        {
        {
            AdvancedRTSGameLayer layerInterface = ((AdvancedRTSGameLayer)(Object)(trackingEvent.getLayerInterface()));
            if (layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0])
            {
                this.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface);
                layerInterface.onMovementFound(this.getTrackingEvent());
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onMovement", e);
        }
        }
    

        public override void onMovementFound(TrackingEvent trackingEvent)
        {
        AdvancedRTSGameLayer layerInterface = ((AdvancedRTSGameLayer)(Object)(trackingEvent.getLayerInterface()));
        if (layerInterface.getGroupInterface()[0] != this.getGroupInterface()[0])
        {
            this.getUnitWaypointBehavior().getPossibleTargetList().add(layerInterface);
        }
        }
    

        public virtual void initRangeHack()
        {
        BasicWeaponPart basicWeaponPart = ((BasicWeaponPart)(Object)(this.getPartInterfaceArray()[0]));
        WeaponProperties weaponProperties = basicWeaponPart.getWeaponProperties();
        this.weaponRange = weaponProperties.getRange();
        this.initRangeAnimation = AdjustedCircleAnimation.createW(this.weaponRange, this.weaponRange, this.getWidth(), this.basicColorFactory.GREEN);
        int32 sensorRange = this.weaponRange * UnitLayer.SENSOR_RANGE_MULTIPLIER;
        this.initSensorRangeAnimation = AdjustedCircleAnimation.createW(sensorRange, sensorRange, this.getWidth(), this.basicColorFactory.RED);
        this.getUnitWaypointBehavior().initRange(this.weaponRange);
        this.fireTimeHelper.delay = (((int32)(weaponProperties.getReloadTime())));
        }
    

        public override void processBuiltTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        if (!(this.getHealthInterface().isAlive()))
        {
            if (this.isReadyForExplosion())
            {
                int32 currentFrame = this.destroyAnimationInterface.getFrame();
                int32 size = this.destroyAnimationInterface.getSize() - 1;
                if (currentFrame == size)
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
                this.setReadyForExplosion(true);
            }
        }
        else
        {
            base.processBuiltTick(allBinaryLayerManager);
        }
        this.captionAnimationHelper.tick();
        this.getUnitWaypointBehavior().processTick(allBinaryLayerManager);
        }
    

        public override void teleportTo(GeographicMapCellPosition geographicMapCellPosition)
        {
        GPoint point = geographicMapCellPosition.getMidPoint();
        this.setPosition(point.getX() - this.getHalfWidth(), point.getY() - this.getHalfHeight(), this.z);
        }
    

        public override GeographicMapCellPosition getCurrentGeographicMapCellPosition()
        {
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(this.allBinaryGameLayerManagerP));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        GeographicMapCellPosition geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(this.x + this.getHalfWidth(), this.y + this.getHalfHeight());
        RaceTrackGeographicMap raceTrackGeographicMap = ((RaceTrackGeographicMap)(Object)(geographicMapInterface));
        if (!(raceTrackGeographicMap.isValid(geographicMapCellPosition)))
        {
            { JR.Throw(new JException(JR.cat("Position is not really on the map: ", JR.str(geographicMapCellPosition)))); return default; }
        }
        return geographicMapCellPosition;
        }
    

        public override void fire(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
        {
        if (this.fireTimeHelper.isTimeTNT())
        {
            this.fireAll(layerManager);
        }
        else
        {
            this.reload();
        }
        }
    

        public override void left()
        {
        this.initResourceAnimation.previousRotation();
        this.decalAnimation.previousRotation();
        this.rotationAnimationInterfaceP.previousRotation();
        }
    

        public override void right()
        {
        this.initResourceAnimation.nextRotation();
        this.decalAnimation.nextRotation();
        this.rotationAnimationInterfaceP.nextRotation();
        }
    

        public override void down()
        {
        VelocityProperties velocityProperties = this.getVehicleProperties().getVelocityProperties();
        if (!(velocityProperties.isOverXYMaxForwardVelocity()))
        {
            this.accelerate(this.decelerationBasicDecimal);
        }
        }
    

        public override void up()
        {
        VelocityProperties velocityProperties = this.getVehicleProperties().getVelocityProperties();
        if (!(velocityProperties.isOverXYMaxForwardVelocity()))
        {
            this.accelerate(this.accelerationBasicDecimal);
        }
        }
    

        public override void initInputProcessors()
        {
        this.inputProcessorArray[Canvas.RIGHT] = new SpecialRightGameInputProcessor(this);
        this.inputProcessorArray[Canvas.LEFT] = new SpecialLeftGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM0] = new SpecialFireGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_POUND] = this.inputProcessorArray[Canvas.KEY_NUM0];
        this.inputProcessorArray[Canvas.DOWN] = new SpecialDownGameInputProcessor(this);
        this.inputProcessorArray[Canvas.UP] = new SpecialUpGameInputProcessor(this);
        base.initInputProcessors();
        }
    

        public override void processInput(AllBinaryLayerManager layerManager)
        {
        BasicArrayList list = this.getGameKeyEventList();
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            Object anyType = list.get(index);
            int32 key = GameKeyEventUtil.getKey(anyType);
            this.inputProcessorArray[key].processEvent(layerManager, GameKeyEvent.NONE);
        }
        list.clear();
        this.groundFriction();
        this.move();
        }
    

        public virtual void accelerate(BasicDecimal accelerate)
        {
        this.getVehicleProperties().getVelocityProperties().addVelocityi(accelerate.getUnscaled(), ((int32)(this.rotationAnimationInterfaceP.getAngleInfoP().getAngle())), 90);
        }
    

        public virtual void fireAll(AllBinaryLayerManager layerManager)
        {
        AngleInfo angleInfo = this.rotationAnimationInterfaceP.getAngleInfoP();
        int32 angle = ((int32)((angleInfo.getAngle() + this.slightAngle)));
        this.hashtable.put(SmallIntegerSingletonFactory.getInstance().getAt(1), SmallIntegerSingletonFactory.getInstance().getAt(((int32)(AngleFactory.getInstance().getAt(angle).getValue()))));
        SalvoInterface salvoInterface = ((SalvoInterface)(Object)(this.getPartInterfaceArray()[0]));
        salvoInterface.process(layerManager, ((int16)(angle)), ((int16)(90)));
        }
    

        public override void downgrade()
        {
        if (this.getLevel() > 1)
        {
            base.downgrade();
        }
        }
    

        public override void upgrade()
        {
        base.upgrade();
        this.initRangeHack();
        }
    

        public virtual void groundFriction()
        {
        VehicleFrictionProperties vehicleFrictionProperties = this.getVehicleProperties().getVehicleFrictionProperties();
        this.getVehicleProperties().getVehicleFrictionProperties().friction(this.getVehicleProperties().getVelocityProperties(), vehicleFrictionProperties.getTireFrictionNominator());
        }
    

        public override void trackTo(String reason)
        {
        WaypointBehaviorBase waypointBehaviorBase = ((WaypointBehaviorBase)(Object)(this.waypointBehaviorBase));
        GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        GPoint point = nextUnvisitedPathGeographicMapCellPosition.getMidPoint();
        int32 dx = (this.getXP() + this.getHalfWidth()) - point.getX();
        int32 dy = (this.getYP() + this.getHalfHeight()) - point.getY();
        this.rtsLogHelper.trackTo(this, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason);
        this.trackToDXY(dx, dy);
        }
    

        public override void trackToDXY(int32 dx, int32 dy)
        {
        int32 angleOfTarget = 0;
        this.trackToDXYTargetAngle(dx, dy, angleOfTarget);
        }
    

        public bool turnTo(int32 dx, int32 dy, int32 targetAngle)
        {
            var targetAngle = targetAngle;
        WaypointBehaviorBase waypointBehaviorBase = ((WaypointBehaviorBase)(Object)(this.waypointBehaviorBase));
        GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        bool evading = false;
        if (JR.same(this.getUnitWaypointBehavior().getSensorAction(), SensorActionFactory.getInstance().EVADE))
        {
            this.rtsLogHelper.evade(this);
            evading = true;
            targetAngle += 180;
        }
        AngleInfo angleInfo = this.rotationAnimationInterfaceP.getAngleInfoP();
        int32 angle = FrameUtil.getInstance().adjustAngleToFrameAngle(angleInfo.getAngle() - 270);
        this.rtsLogHelper.turnTo(this, dx, dy, angleInfo, angle, this.movementAngle, evading, targetAngle);
        GameKeyEventFactory gameKeyEventFactory = GameKeyEventFactory.getInstance();
        if ((dx == 0) && (dy == 0))
        {
            this.rtsLogHelper.doneMoving(this);
            return true;
        }
        else if ((((int32)(this.movementAngle.getValue()))) == angle)
        {
            if ((dx > 0) && (JR.same(this.movementAngle, this.angleFactory.LEFT)))
            {
                this.rtsLogHelper.movingLeft(this);
                return false;
            }
            if ((dx < 0) && (JR.same(this.movementAngle, this.angleFactory.RIGHT)))
            {
                this.rtsLogHelper.movingRight(this);
                return false;
            }
            if ((dy > 0) && (JR.same(this.movementAngle, this.angleFactory.UP)))
            {
                this.rtsLogHelper.movingUp(this);
                return false;
            }
            if ((dy < 0) && (JR.same(this.movementAngle, this.angleFactory.DOWN)))
            {
                this.rtsLogHelper.movingDown(this);
                return false;
            }
            this.rtsLogHelper.currentMoveEnded(this);
            if ((JR.same(this.movementAngle, this.angleFactory.LEFT)) || (JR.same(this.movementAngle, this.angleFactory.RIGHT)))
            {
                this.handleDeltalY(dx, dy);
            }
            else if ((JR.same(this.movementAngle, this.angleFactory.UP)) || (JR.same(this.movementAngle, this.angleFactory.DOWN)))
            {
                this.handleDeltalX(dx, dy);
            }
            return true;
        }
        else
        {
            if (!JR.same(nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            {
                if (!JR.same(this.steeringInsideGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition))
                {
                    if ((JMath.abs(dx) > JMath.abs(dy)) && (dy != 0))
                    {
                        this.handleDeltalY(dx, dy);
                    }
                    else if (dx != 0)
                    {
                        this.handleDeltalX(dx, dy);
                    }
                    else
                    {
                        this.handleDeltalY(dx, dy);
                    }
                }
                int32 deltaAngle2 = this.movementAngle.getValue() - angle;
                if (deltaAngle2 > 0)
                {
                    this.rtsLogHelper.rotateRight(this);
                    this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.RIGHT));
                }
                else
                {
                    this.rtsLogHelper.rotateLeft(this);
                    this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.LEFT));
                }
                return true;
            }
            else
            {
                this.rtsLogHelper.noRotation(this);
            }
            return false;
        }
        }
    

        public void handleDeltalX(int32 dx, int32 dy)
        {
        WaypointBehaviorBase waypointBehaviorBase = ((WaypointBehaviorBase)(Object)(this.waypointBehaviorBase));
        GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        if (dx > 0)
        {
            this.movementAngle = this.angleFactory.LEFT;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        }
        else
        {
            this.movementAngle = this.angleFactory.RIGHT;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        }
        this.rtsLogHelper.handle(this, this.movementAngle);
        }
    

        public void handleDeltalY(int32 dx, int32 dy)
        {
        WaypointBehaviorBase waypointBehaviorBase = ((WaypointBehaviorBase)(Object)(this.waypointBehaviorBase));
        GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition = waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition();
        if (dy > 0)
        {
            this.movementAngle = this.angleFactory.UP;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        }
        else
        {
            this.movementAngle = this.angleFactory.DOWN;
            this.steeringInsideGeographicMapCellPosition = nextUnvisitedPathGeographicMapCellPosition;
        }
        this.rtsLogHelper.handle(this, this.movementAngle);
        }
    

        public void trackToDXYTargetAngle(int32 dx, int32 dy, int32 targetAngle)
        {
        BasicArrayList list = this.getUnitWaypointBehavior().getSteeringVisitorList();
        if (list.size() > 0)
        {
            for (int32 index = list.size() - 1; index >= 0; index--)
            {
                SteeringVisitor steeringVisitor = ((SteeringVisitor)(Object)(list.get(index)));
                Object anyType = steeringVisitor.visit(this);
                if (anyType == null)
                {
                    list.removeAt(index);
                }
            }
            this.fireOrMove();
        }
        else if (!(this.turnTo(dx, dy, targetAngle)))
        {
            this.fireOrMove();
        }
        }
    

        public virtual void fireOrMove()
        {
        GameKeyEventFactory gameKeyEventFactory = GameKeyEventFactory.getInstance();
        if (this.getUnitWaypointBehavior().needToMove())
        {
            this.rtsLayer2LogHelper.steeringUp(this);
            if (this.showMoreCaptionStates && (!(this.captionAnimationHelper.isShowing())))
            {
                this.captionAnimationHelper.update(UnitLayer.MOVE, this.basicColorFactory.GREEN);
            }
            this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.UP));
        }
        else
        {
            this.captionAnimationHelper.update(CommonPhoneStrings.getInstance().FIRE, this.basicColorFactory.RED);
            this.rtsLayer2LogHelper.steeringFireOrStop(this);
            this.allStop();
            this.getGameKeyEventList().add(gameKeyEventFactory.getInstanceForKey(this, Canvas.KEY_NUM0));
            TrackingEventHandler.getInstance().fireEvent(this.getTrackingEvent());
        }
        }
    

        public override void move()
        {
        {
            VelocityProperties velocityProperties = this.getVehicleProperties().getVelocityProperties();
            int64 velocityXScaled = ((int64)(velocityProperties.getVelocityXBasicDecimalP().getScaled()));
            int64 velocityYScaled = ((int64)(velocityProperties.getVelocityYBasicDecimalP().getScaled()));
            this.getUnitWaypointBehavior().move();
            if ((velocityXScaled != 0L) || (velocityYScaled != 0L))
            {
                this.getUnitWaypointBehavior().setMoving(true);
                GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(this.allBinaryGameLayerManagerP));
                BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
                this.layerPartialCellPositionsUtil.getAllDXY(geographicMapInterface, this, ((int32)(velocityXScaled)), ((int32)(velocityYScaled)), UnitLayer.getPartialpositionlist());
                GeographicMapCellPosition cellPosition = ((GeographicMapCellPosition)(Object)(DropCellPositionHistory.getInstance().getCellPositionWithDrop(UnitLayer.getPartialpositionlist())));
                if (JR.same(cellPosition, this.cellPositionFactory.NONE))
                {
                    AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                    TiledLayerUtil tiledLayerUtil = TiledLayerUtil.getInstance();
                    int32 x = this.x + (((int32)(velocityXScaled)));
                    int32 y = this.y + (((int32)(velocityYScaled)));
                    x = tiledLayerUtil.keepOnMapX(tiledLayer, x, this.getWidth());
                    y = tiledLayerUtil.keepOnMapY(tiledLayer, y, this.getHeight());
                    this.setPosition(x, y, this.z);
                }
                else
                {
                    AllBinaryLayer allbinaryLayer = DropCellPositionHistory.getInstance().getLayerInterface(cellPosition);
                    this.getUnitWaypointBehavior().setMovingFromStopped(false);
                    this.getUnitWaypointBehavior().addBuildingChase(allbinaryLayer, cellPosition);
                }
            }
            if (this.getUnitWaypointBehavior().isMoving())
            {
                TrackingEventHandler.getInstance().fireEvent(this.getTrackingEvent());
            }
            else
            {
                this.getUnitWaypointBehavior().setMovingFromStopped(false);
            }
            if (this.getUnitWaypointBehavior().isMovingFromStopped() && this.isVisible())
            {
                SecondaryPlayerQueueFactory.getInstance().add(this.moveSoundInterface);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "move", e);
        }
        }
    

        public override void allStop()
        {
        VelocityProperties velocityProperties = this.getVehicleProperties().getVelocityProperties();
        velocityProperties.getVelocityXBasicDecimalP().setint(0);
        velocityProperties.getVelocityYBasicDecimalP().setint(0);
        }
    

        public override void paint(Graphics graphics)
        {
        if (this.isVisible())
        {
            base.paint(graphics);
            ViewPositionBase viewPosition = this.getViewPosition();
            int32 viewX = viewPosition.getX();
            int32 viewY = viewPosition.getY();
            this.decalAnimation.paintXY(graphics, viewX, viewY);
            this.rangeAnimation.paintXY(graphics, viewX, viewY);
            this.sensorRangeAnimation.paintXY(graphics, viewX, viewY);
            this.damageFloatersPaintableInterface.paint(graphics);
            this.healthBar.paint(graphics);
            this.captionAnimationHelper.paintXY(graphics, viewX, viewY);
            this.pathAnimation.paintXY(graphics, viewX, viewY);
            this.resourceAnimation.paintXY(graphics, viewX, viewY);
        }
        }
    

        public virtual void onBuildingEvent(RTSLayerEvent event)
        {
        BuildingLayer buildingLayer = ((BuildingLayer)(Object)(event.getRtsLayer()));
        this.getUnitWaypointBehavior().moveAwayFromBuilding(buildingLayer);
        }
    

        public virtual VehicleProperties getVehicleProperties()
        {
        return this.vehicleProperties;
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
    

        public override void setDestroyed(bool destroyed)
        {
        this.logUtil.putF(this.commonStrings.START, this, "setDestroyed");
        base.setDestroyed(destroyed);
        if (this.isDestroyed())
        {
            WaypointEventHandlerFactory.getInstance(this.getGroupInterface()[0]).removeListener(this.getUnitWaypointBehavior());
            TrackingEventHandler.getInstance().removeListener(this);
            BuildingEventHandler.getInstance().removeListener(this);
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
    

        public virtual int32 getLoad()
        {
        return this.resourceLoad;
        }
    

        public virtual void clearResourceAnimation()
        {
        this.resourceAnimation = ((IndexedAnimation)(Object)(NullIndexedAnimationFactory.getFactoryInstance().getInstance(0)));
        }
    

        public override void setLoad(int32 resource)
        {
        if (resource > 0)
        {
            this.resourceAnimation = this.initResourceAnimation;
        }
        else
        {
            this.clearResourceAnimation();
        }
        this.resourceLoad = resource;
        }
    

        public virtual void addLoad(int32 resource)
        {
        this.resourceLoad += resource;
        }
    

        public override void handleCost(PathFindingLayerInterface ownerLayer)
        {
        if (this.getLoad() > 0)
        {
            this.CAPITAL_EVENT.setValue(this.getLoad());
            CapitalEventHandlerFactory.getInstance(ownerLayer.getGroupInterface()[0]).fireEvent(this.CAPITAL_EVENT);
            this.setLoad(0);
        }
        }
    

        public override SelectionHudPaintable createHudPaintable()
        {
        RTSLayerHudPaintable rtsLayerHudPaintable = RTSLayerHudPaintable.getInstance();
        rtsLayerHudPaintable.setBasicColorP(this.allBinaryGameLayerManagerP.getForegroundBasicColor());
        rtsLayerHudPaintable.setRtsLayer(this);
        return rtsLayerHudPaintable;
        }
    

        public override SelectionHudPaintable getHudPaintable()
        {
        RTSLayerHudPaintable rtsLayerHudPaintable = RTSLayerHudPaintable.getInstance();
        return rtsLayerHudPaintable;
        }
    

        public override int32 getType()
        {
        return 1;
        }
    

        public static int32 getStaticType()
        {
        return 1;
        }
    

        public virtual UnitWaypointBehavior getUnitWaypointBehavior()
        {
        return ((UnitWaypointBehavior)(Object)(this.getWaypointBehavior()));
        }
    

        public override TrackingEvent getTrackingEvent()
        {
        return this.trackingEvent;
        }
    

        public override CaptionAnimationHelperBase getCaptionAnimationHelper()
        {
        return this.captionAnimationHelper;
        }
    

        public override bool isSelfUpgradeable()
        {
        return false;
        }
    

        public virtual int16 getMaxResourceLoad()
        {
        return this.maxResourceLoad;
        }
    

        public static BasicArrayList getPartialpositionlist()
        {
        return UnitLayer.partialPositionList;
        }
    }
}

