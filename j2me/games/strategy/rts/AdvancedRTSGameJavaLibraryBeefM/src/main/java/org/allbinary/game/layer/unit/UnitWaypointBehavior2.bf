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

    public class UnitWaypointBehavior2 : UnitWaypointBehavior
    {
        public LogUtil logUtil;
        public UnitWaypointStrings unitWaypointStrings;
        public BasicColorFactory basicColorFactory;
        public LayerDistanceUtil layerDistanceUtil;
        public ThreadPool pathFindingThreadPool;
        public TimeDelayHelper progressTimeDelayHelper;
        public BasicArrayList wanderPathsList;
        public WaypointPathRunnableBase waypointPathRunnable;
        public int32 sensorRange;
        public int32 closeRange;
        public GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition;
        public GeographicMapCellPosition afterNextUnvisitedPathGeographicMapCellPosition;
        public bool waitingOnTargetPath;
        public bool waitingOnWaypointPath;
        public CollidableDestroyableDamageableLayer targetWithoutCachedPathLayerInterface;
        public BuildingSteeringVisitor buildingSteeringVisitor;
        public static BasicArrayList runningWaypointPathList;
        public const String TARGET_DISTANCE = "Target Distance";
        public const String TARGET_LAYER = "Target Layer";

        static this()
        {
            UnitWaypointBehavior2.runningWaypointPathList = new BasicArrayListD();
        }

        public void jfields_UnitWaypointBehavior2()
        {
            this.logUtil = LogUtil.getInstance();
            this.unitWaypointStrings = UnitWaypointStrings.getInstance();
            this.basicColorFactory = BasicColorFactory.getInstance();
            this.layerDistanceUtil = LayerDistanceUtil.getInstance();
            this.pathFindingThreadPool = PathFindingThreadPool.getInstance();
            this.sensorRange = 0;
            this.closeRange = 0;
            this.nextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            this.afterNextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();
            this.buildingSteeringVisitor = new BuildingSteeringVisitor();
        }
    

        public this(UnitLayer ownerAdvancedRTSGameLayer, AdvancedRTSGameLayer fakeWaypoint) : base(ownerAdvancedRTSGameLayer, fakeWaypoint)
        {
            this.jfields_UnitWaypointBehavior2();
        
        this.progressTimeDelayHelper = new TimeDelayHelper(5000);
        this.wanderPathsList = new BasicArrayListD();
        Features features = Features.getInstance();
        this.waypointPathRunnable = ((J2MEUtil.isHTML()) ? (new MultipassWaypointPathRunnable()) : (new WaypointPathRunnable()));
        }
    

        public override void initRange(int32 weaponRange)
        {
        base.initRange(weaponRange);
        this.closeRange = weaponRange;
        this.sensorRange = weaponRange * 4;
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.initRange(this.associatedAdvancedRTSGameLayer, this.closeRange, this.sensorRange);
        }
    

        public override GeographicMapCellPosition getNextUnvisitedPathGeographicMapCellPosition()
        {
        return this.nextUnvisitedPathGeographicMapCellPosition;
        }
    

        public override bool isRunning()
        {
        if (this.waypointPathRunnable.isRunning())
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public override void processTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        if (this.waypointPathRunnable.isRunning())
        {
            if (!JR.same(this.waypointPathsListP, UnitWaypointBehavior2.runningWaypointPathList))
            {
                this.waypointPathRunnable.setRunning(false);
                if (this.waitingOnTargetPath)
                {
                    this.setTargetPath();
                }
                else if (this.waitingOnWaypointPath)
                {
                    this.setWaypointPath(((AdvancedRTSGameLayer)(Object)(this.waypointPathRunnable.getTargetLayer())));
                }
                else
                {
                    { JR.Throw(new JException("Should not happen")); return; }
                }
            }
            else
            {
                return;
            }
        }
        this.processTargetList();
        if (!(this.waypointPathRunnable.isRunning()))
        {
            this.processWaypoint();
        }
        else
        {
            return;
        }
        if (!(this.waypointPathRunnable.isRunning()))
        {
            this.processTargeting();
        }
        else
        {
            return;
        }
        if (!(this.waypointPathRunnable.isRunning()))
        {
            this.teleportIfNoProgress();
        }
        else
        {
            return;
        }
        }
    

        public void onEnemyMovement(AdvancedRTSGameLayer layerInterface)
        {
        int32 anotherTargetDistance = this.layerDistanceUtil.getDistance(this.associatedAdvancedRTSGameLayer, layerInterface);
        if (JR.same(layerInterface, this.currentTargetLayerInterfaceP))
        {
            this.setCurrentTargetDistance(anotherTargetDistance);
        }
        else
        {
            this.processPossibleTarget(layerInterface, anotherTargetDistance);
        }
        }
    

        public void processPossibleTarget(AdvancedRTSGameLayer layerInterface, int32 anotherTargetDistance)
        {
        bool isShorterThanCurrentTargetDistance = this.getCurrentTargetDistance() > anotherTargetDistance;
        bool isCurrentTargetDestroyed = (!JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) && this.currentTargetLayerInterfaceP.isDestroyed();
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance, isShorterThanCurrentTargetDistance, isCurrentTargetDestroyed);
        if ((this.isWaypointListEmptyOrOnlyTargets() && this.isInSensorRange(layerInterface, anotherTargetDistance)) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed))
        {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processSetTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTarget(layerInterface, anotherTargetDistance);
        }
        else if (this.isCloseRange(layerInterface, anotherTargetDistance) && (isShorterThanCurrentTargetDistance || isCurrentTargetDestroyed))
        {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processPossibleTargetCloser(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
            this.setTarget(layerInterface, anotherTargetDistance);
        }
        }
    

        public void teleportIfNoProgress()
        {
        if (this.isTrackingWaypoint() || this.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed())
        {
            if (this.progressTimeDelayHelper.isTimeTNT() && (!JR.same(this.nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)))
            {
                this.associatedAdvancedRTSGameLayer.teleportTo(this.nextUnvisitedPathGeographicMapCellPosition);
            }
            if (this.getCompleteTimeDelayHelper().isTimeTNT())
            {
                GeographicMapCellPosition geographicMapCellPosition = ((GeographicMapCellPosition)(Object)(this.currentGeographicMapCellHistoryP.getTracked().get(this.currentGeographicMapCellHistoryP.getSize() - 1)));
                this.associatedAdvancedRTSGameLayer.teleportTo(geographicMapCellPosition);
            }
        }
        }
    

        public void setTarget(AdvancedRTSGameLayer layerInterface, int32 anotherTargetDistance)
        {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTarget(this.associatedAdvancedRTSGameLayer, this, layerInterface, anotherTargetDistance);
        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.TARGET, BasicColorFactory.getInstance().GREEN);
        this.associatedAdvancedRTSGameLayer.setLoad(0);
        this.setCurrentTargetDistance(anotherTargetDistance);
        this.setCurrentTargetLayerInterface(layerInterface);
        this.setTrackingWaypoint(false);
        this.targetList.clear();
        if ((!(this.isCloseRange(layerInterface, anotherTargetDistance))) && this.canInsertWaypoint(0, this.currentTargetLayerInterfaceP))
        {
            GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
            PathFindingLayerInterface pathFindingLayerInterface = (((PathFindingLayerInterface)(Object)(this.currentTargetLayerInterfaceP)));
            WaypointBase waypoint = pathFindingLayerInterface.getWaypointBehavior().getWaypoint();
            BasicArrayList list = waypoint.getPathsListFromCacheOnly(geographicMapCellPosition);
            this.setWaypointPathsList(list);
            if (this.waypointPathsListP == null)
            {
                this.targetWithoutCachedPathLayerInterface = this.currentTargetLayerInterfaceP;
            }
            else if (this.waypointPathsListP.size() != 0)
            {
                this.setTargetPath();
            }
        }
        }
    

        public void setTargetPath()
        {
        if (!JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()))
        {
            if (this.currentTargetLayerInterfaceP.isDestroyed())
            {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPath(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.KILL, this.basicColorFactory.ORANGE);
                this.clearTarget();
                return;
            }
            if (JR.same(this.currentTargetLayerInterfaceP, this.waypointPathRunnable.getTargetLayer()))
            {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.setTargetPathIgnoreNewPath(this.associatedAdvancedRTSGameLayer, this);
                this.insertWaypoint(0, this.currentTargetLayerInterfaceP);
                this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
            }
        }
        }
    

        public override void setGeographicMapCellHistoryPath(BasicArrayList geographicMapCellPositionBasicArrayList)
        {
        this.setCurrentPathGeographicMapCellPosition(SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION);
        this.nextUnvisitedPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        base.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
        }
    

        public void processWaypoint()
        {
        int32 size = this.targetList.size();
        if (size > 0)
        {
            AdvancedRTSGameLayer targetLayer = ((AdvancedRTSGameLayer)(Object)(this.targetList.get(0)));
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypoint(this.associatedAdvancedRTSGameLayer, this, targetLayer, size);
            if (targetLayer.isDestroyed())
            {
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.WAYPOINT_DESTROYED_SHORT, this.basicColorFactory.YELLOW);
                this.removeWaypoint(targetLayer, this.unitWaypointStrings.WAYPOINT_DESTROYED);
            }
            else
            {
                GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
                if (this.isTrackingWaypoint())
                {
                    this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTracked(this.associatedAdvancedRTSGameLayer, this);
                    if (this.visitIfAtMidPoint(geographicMapCellPosition))
                    {
                        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processWaypointTrackedVisit(this.associatedAdvancedRTSGameLayer, geographicMapCellPosition);
                    }
                    if (this.currentGeographicMapCellHistoryP.isAllVisited2() && (!JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())))
                    {
                        AdvancedRTSGameLayer oldWaypointLayer = ((AdvancedRTSGameLayer)(Object)(this.currentTargetLayerInterfaceP));
                        oldWaypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.ALL_VISITED_SHORT, this.basicColorFactory.GREEN);
                        this.removeWaypoint(((AdvancedRTSGameLayer)(Object)(this.currentTargetLayerInterfaceP)), this.unitWaypointStrings.ALL_VISITED);
                    }
                }
                else if ((this.currentTargetLayerInterfaceP == null) || this.waypointOverridesAttacking)
                {
                    BasicArrayList list = targetLayer.getWaypointBehavior().getWaypoint().getPathsListFromCacheOnly(geographicMapCellPosition);
                    this.setWaypointPathsList(list);
                    if (this.waypointPathsListP == null)
                    {
                        this.waitingOnWaypointPath = true;
                        this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.THINKING, this.basicColorFactory.GREEN);
                        this.runWaypointPathTask(targetLayer);
                        return;
                    }
                    this.setWaypointPath(targetLayer);
                }
            }
        }
        }
    

        public void wander()
        {
        if (this.currentGeographicMapCellHistoryP.isAllVisited2())
        {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.wander(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.WANDERING, this.basicColorFactory.RED);
            this.wanderPathsList.clear();
            this.wanderPathsList.add(this.associatedAdvancedRTSGameLayer.getSurroundingGeographicMapCellPositionList());
            this.setRandomGeographicMapCellHistory(this.wanderPathsList);
        }
        this.visitIfAtMidPoint(this.getCurrentPathGeographicMapCellPosition());
        this.updateCurrentPathGeographicMapCellPosition();
        this.associatedAdvancedRTSGameLayer.trackTo(this.unitWaypointStrings.NEXT_PATH_NODE);
        }
    

        public bool visitIfAtMidPoint(GeographicMapCellPosition geographicMapCellPosition)
        {
        UnitLayer unitLayer = this.associatedAdvancedRTSGameLayer;
        if ((!JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (JR.same(this.nextUnvisitedPathGeographicMapCellPosition, geographicMapCellPosition)))
        {
            GPoint point = geographicMapCellPosition.getMidPoint();
            GPoint afterNextPoint = this.afterNextUnvisitedPathGeographicMapCellPosition.getMidPoint();
            bool beyondMidPoint = true;
            if (geographicMapCellPosition.getColumn() == this.afterNextUnvisitedPathGeographicMapCellPosition.getColumn())
            {
            }
            else if (point.getX() < afterNextPoint.getX())
            {
                if ((unitLayer.getXP() + unitLayer.getHalfWidth()) < point.getX())
                {
                    beyondMidPoint = false;
                }
            }
            else
            {
                if ((unitLayer.getXP() + unitLayer.getHalfWidth()) > point.getX())
                {
                    beyondMidPoint = false;
                }
            }
            if (geographicMapCellPosition.getRow() == this.afterNextUnvisitedPathGeographicMapCellPosition.getRow())
            {
            }
            else if (point.getY() < afterNextPoint.getY())
            {
                if ((unitLayer.getYP() + unitLayer.getHalfHeight()) < point.getY())
                {
                    beyondMidPoint = false;
                }
            }
            else
            {
                if ((unitLayer.getYP() + unitLayer.getHalfHeight()) > point.getY())
                {
                    beyondMidPoint = false;
                }
            }
            if (beyondMidPoint)
            {
                return this.currentGeographicMapCellHistoryP.visit(geographicMapCellPosition);
            }
        }
        return false;
        }
    

        public void processTargetList()
        {
        this.targetWithoutCachedPathLayerInterface = CollidableDestroyableDamageableLayer.getNullInstance();
        for (int32 index = this.getPossibleTargetList().size() - 1; index >= 0; index--)
        {
            AdvancedRTSGameLayer layerInterface = ((AdvancedRTSGameLayer)(Object)(this.getPossibleTargetList().get(index)));
            if (layerInterface.isDestroyed())
            {
                this.getPossibleTargetList().remove(layerInterface);
            }
            else
            {
                this.onEnemyMovement(layerInterface);
            }
        }
        if (!JR.same(this.targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer.getNullInstance()))
        {
            this.waitingOnTargetPath = true;
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.THINKING_ABOUT_TARGET, this.basicColorFactory.GREEN);
            this.runWaypointPathTask(((AdvancedRTSGameLayer)(Object)(this.currentTargetLayerInterfaceP)));
        }
        this.getPossibleTargetList().clear();
        }
    

        public void processTargeting()
        {
        if ((!JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) && (this.isInSensorRange(this.currentTargetLayerInterfaceP, this.getCurrentTargetDistance()) || this.isTrackingWaypoint()))
        {
            if (this.currentTargetLayerInterfaceP.isDestroyed())
            {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.targetDestroyed(this.associatedAdvancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.KILL, this.basicColorFactory.ORANGE);
                this.clearTarget();
                return;
            }
            int32 dx = 0;
            int32 dy = 0;
            if (this.isTrackingWaypoint())
            {
                this.updateCurrentPathGeographicMapCellPosition();
                GPoint point = this.nextUnvisitedPathGeographicMapCellPosition.getMidPoint();
                dx = (this.associatedAdvancedRTSGameLayer.getXP() + this.associatedAdvancedRTSGameLayer.getHalfWidth()) - point.getX();
                dy = (this.associatedAdvancedRTSGameLayer.getYP() + this.associatedAdvancedRTSGameLayer.getHalfHeight()) - point.getY();
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargeting(this.associatedAdvancedRTSGameLayer, dx, dy);
            }
            else
            {
                this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.processTargetingNonWayPoint(this.associatedAdvancedRTSGameLayer, dx, dy);
                dx = (this.associatedAdvancedRTSGameLayer.getXP() + this.associatedAdvancedRTSGameLayer.getHalfWidth()) - (this.currentTargetLayerInterfaceP.getXP() + this.currentTargetLayerInterfaceP.getHalfWidth());
                dy = (this.associatedAdvancedRTSGameLayer.getYP() + this.associatedAdvancedRTSGameLayer.getHalfHeight()) - (this.currentTargetLayerInterfaceP.getYP() + this.currentTargetLayerInterfaceP.getHalfHeight());
            }
            this.associatedAdvancedRTSGameLayer.trackToDXY(dx, dy);
        }
        else
        {
            if (this.associatedAdvancedRTSGameLayer.getParentLayer().isDestroyed())
            {
                this.wander();
            }
            else
            {
                if (this.associatedAdvancedRTSGameLayer.showMoreCaptionStates)
                {
                    this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.STOP, this.basicColorFactory.YELLOW);
                }
                this.associatedAdvancedRTSGameLayer.allStop();
            }
        }
        }
    

        public void updateCurrentPathGeographicMapCellPosition()
        {
        this.setLastPathGeographicMapCellPosition(this.getCurrentPathGeographicMapCellPosition());
        this.setCurrentPathGeographicMapCellPosition(this.nextUnvisitedPathGeographicMapCellPosition);
        this.nextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getFirstUnvisited();
        this.afterNextUnvisitedPathGeographicMapCellPosition = this.currentGeographicMapCellHistoryP.getAfterIfNotLast(this.nextUnvisitedPathGeographicMapCellPosition);
        if (!JR.same(this.getCurrentPathGeographicMapCellPosition(), this.nextUnvisitedPathGeographicMapCellPosition))
        {
            this.progressTimeDelayHelper.setStartTimeTNT();
        }
        }
    

        public void setWaypointPath(AdvancedRTSGameLayer waypointLayer)
        {
        if (this.waypointPathsListP.size() != 0)
        {
            this.setCurrentTargetLayerInterface(waypointLayer);
            int32 MAX = JInteger.MAX_VALUE;
            this.setCurrentTargetDistance(MAX);
            this.setRandomGeographicMapCellHistory(this.waypointPathsListP);
        }
        else
        {
            waypointLayer.getWaypointBehavior().getWaypoint().visit(this.associatedAdvancedRTSGameLayer);
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.ALREADY_THERE_SHORT, this.basicColorFactory.YELLOW);
            this.removeWaypoint(waypointLayer, this.unitWaypointStrings.ALREADY_THERE);
        }
        }
    

        public void runWaypointPathTask(AdvancedRTSGameLayer waypointLayer)
        {
        this.setWaypointPathsList(UnitWaypointBehavior2.runningWaypointPathList);
        if (this.waypointPathRunnable.isRunning())
        {
            { JR.Throw(new JException("Should never be running here")); return; }
        }
        this.waypointPathRunnable.setRunning(true);
        this.waypointPathRunnable.setUnitLayer(this.associatedAdvancedRTSGameLayer);
        this.waypointPathRunnable.setTargetLayer(waypointLayer);
        this.pathFindingThreadPool.runTask(this.waypointPathRunnable);
        }
    

        public void removeWaypoint(RTSLayer waypointLayer, String reason)
        {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypoint(this.associatedAdvancedRTSGameLayer, this, waypointLayer, reason);
        this.targetList.remove(waypointLayer);
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointList(this.associatedAdvancedRTSGameLayer, this, this.targetList);
        if (JR.same(this.currentTargetLayerInterfaceP, waypointLayer))
        {
            this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.removeWaypointClear(this.associatedAdvancedRTSGameLayer);
            this.clearTarget();
        }
        }
    

        public override void clearTarget()
        {
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.clearTarget(this.associatedAdvancedRTSGameLayer);
        this.setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer.getNullInstance());
        this.setTrackingWaypoint(false);
        int32 MAX = JInteger.MAX_VALUE;
        this.setCurrentTargetDistance(MAX);
        TrackingEventHandler.getInstance().fireEvent(this.associatedAdvancedRTSGameLayer.getTrackingEvent());
        }
    

        public override bool isWaypointListEmptyOrOnlyTargets()
        {
        BasicArrayList list = this.targetList;
        if (list.size() == 0)
        {
            return true;
        }
        for (int32 index = list.size() - 1; index >= 0; index--)
        {
            AdvancedRTSGameLayer layerInterface = ((AdvancedRTSGameLayer)(Object)(list.get(index)));
            if (layerInterface.isWaypointListEmptyOrOnlyTargets())
            {
                return false;
            }
        }
        return true;
        }
    

        public bool isCloseRange(AdvancedRTSGameLayer layerInterface, int32 targetDistance)
        {
        return targetDistance < (this.closeRange + layerInterface.getHalfHeight());
        }
    

        public override bool isInSensorRange(CollidableDestroyableDamageableLayer layerInterface, int32 targetDistance)
        {
        return targetDistance < (this.sensorRange + layerInterface.getHalfHeight());
        }
    

        public override String getCurrentTargetingStateString()
        {
        StringMaker stringBuffer = new StringMaker();
        if (!JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()))
        {
            stringBuffer.append_(UnitWaypointBehavior2.TARGET_LAYER);
            stringBuffer.append_(this.commonSeps.SPACE);
            stringBuffer.append_(this.currentTargetLayerInterfaceP.getName());
            stringBuffer.append_(" with ");
            stringBuffer.append_(UnitWaypointBehavior2.TARGET_DISTANCE);
            stringBuffer.append_(this.commonSeps.SPACE);
            stringBuffer.appendint(this.getCurrentTargetDistance());
        }
        return JR.toString(stringBuffer);
        }
    

        public override void addWaypointFromUser(AdvancedRTSGameLayer advancedRTSGameLayer)
        {
        if (advancedRTSGameLayer.isDestroyed())
        {
            { JR.Throw(new JException(JR.cat("Trying to add a dead: ", JR.str(advancedRTSGameLayer)))); return; }
        }
        this.associatedAdvancedRTSGameLayer.waypoint2LogHelperP.addWaypointFromUser(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        this.targetList.clear();
        this.targetList.add(advancedRTSGameLayer);
        this.clearTarget();
        }
    

        public override void addBuildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
        {
        if (!(this.buildingSteeringVisitor.getList().contains(allbinaryLayer)))
        {
            this.buildingSteeringVisitor.getList().add(allbinaryLayer);
            this.buildingSteeringVisitor.getPositionList().add(cellPosition);
        }
        if (!(this.getSteeringVisitorList().contains(this.buildingSteeringVisitor)))
        {
            this.getSteeringVisitorList().add(this.buildingSteeringVisitor);
        }
        }
    

        public bool buildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
        {
        return this.associatedAdvancedRTSGameLayer.buildingChase(allbinaryLayer, cellPosition);
        }
    }

    public class BuildingSteeringVisitor : SteeringVisitor
    {
        public BasicArrayList positionList;

        public this()
        {
            this.jfields_BuildingSteeringVisitor();
        }

        public void jfields_BuildingSteeringVisitor()
        {
            this.positionList = new BasicArrayListD();
        }
        

        public virtual Object visit(Object anyType)
        {
            LogUtil logUtil = LogUtil.getInstance();
            {
                if (this.getList().size() > 0)
                {
                    AllBinaryLayer allbinaryLayer = ((AllBinaryLayer)(Object)(this.getList().get(0)));
                    GeographicMapCellPosition cellPosition = ((GeographicMapCellPosition)(Object)(this.getPositionList().get(0)));
                    bool clear = this.buildingChase(allbinaryLayer, cellPosition);
                    if (clear)
                    {
                        this.getList().clear();
                        this.positionList.clear();
                        return NullUtil.getInstance().NULL_OBJECT;
                    }
                    return BooleanFactory.getInstance().FALSE;
                }
                return NullUtil.getInstance().NULL_OBJECT;
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
                return NullUtil.getInstance().NULL_OBJECT;
            }
        }
        

        public virtual BasicArrayList getPositionList()
        {
            return this.positionList;
        }
    }
}

