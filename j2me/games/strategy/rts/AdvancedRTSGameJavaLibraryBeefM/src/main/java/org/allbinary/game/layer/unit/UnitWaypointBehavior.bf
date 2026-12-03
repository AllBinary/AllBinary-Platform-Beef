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

    public class UnitWaypointBehavior : WaypointBehaviorBase, WaypointEventListenerInterface
    {
        public CommonSeps commonSeps;
        public UnitWaypointStrings unitWaypointStrings;
        public int32 longWeaponRange;
        public SensorAction sensorAction;
        public TimeDelayHelper completeTimeDelayHelper;
        public GeographicMapCellHistory currentGeographicMapCellHistoryP;
        public GeographicMapCellPosition lastPathGeographicMapCellPosition;
        public GeographicMapCellPosition currentPathGeographicMapCellPosition;
        public CollidableDestroyableDamageableLayer FAKE_WAYPOINT_LAYER;
        public BasicArrayList targetList;
        public BasicArrayList possibleTargetList;
        public UnitLayer associatedAdvancedRTSGameLayer;
        public bool moving;
        public bool movingFromStopped;
        public BasicArrayList waypointPathsListP;
        public int32 currentTargetDistance;
        public CollidableDestroyableDamageableLayer currentTargetLayerInterfaceP;
        public bool trackingWaypoint;
        public TimeDelayHelper repeatedToLong;

        public void jfields_UnitWaypointBehavior()
        {
            this.commonSeps = CommonSeps.getInstance();
            this.unitWaypointStrings = UnitWaypointStrings.getInstance();
            this.longWeaponRange = 0;
            this.sensorAction = SensorActionFactory.getInstance().ATTACK;
            this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            this.currentPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            this.moving = false;
            this.movingFromStopped = false;
            this.waypointPathsListP = BasicArrayListUtil.getInstance().getImmutableInstance();
            this.currentTargetDistance = JInteger.MAX_VALUE;
            this.currentTargetLayerInterfaceP = CollidableDestroyableDamageableLayer.getNullInstance();
            this.repeatedToLong = new TimeDelayHelper(22000);
        }
    

        public this(UnitLayer associatedAdvancedRTSGameLayer, CollidableDestroyableDamageableLayer fakeWaypoint)
        {
            this.jfields_UnitWaypointBehavior();
        this.associatedAdvancedRTSGameLayer = associatedAdvancedRTSGameLayer;
        this.completeTimeDelayHelper = new TimeDelayHelper(30000);
        this.targetList = new BasicArrayListD();
        this.possibleTargetList = new BasicArrayListD();
        this.setWaypointPathsList(BasicArrayListUtil.getInstance().getImmutableInstance());
        this.currentGeographicMapCellHistoryP = new GeographicMapCellHistory();
        this.FAKE_WAYPOINT_LAYER = fakeWaypoint;
        }
    

        public virtual void initRange(int32 weaponRange)
        {
        this.longWeaponRange = weaponRange / 2;
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onWaypointEvent(RTSLayerEvent event)
        {
        AdvancedRTSGameLayer advancedRTSGameLayer = ((AdvancedRTSGameLayer)(Object)(event.getRtsLayer()));
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.onWaypointEvent(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
        if (this.associatedAdvancedRTSGameLayer.isSelected())
        {
            this.addWaypointFromUser(advancedRTSGameLayer);
        }
        else if (advancedRTSGameLayer.shouldAddWaypointFromBuilding())
        {
            this.addWaypointFromBuilding(advancedRTSGameLayer);
        }
        }
    

        public virtual void addWaypointFromUser(AdvancedRTSGameLayer advancedRTSGameLayer)
        {
        }
    

        public void addWaypointFromBuilding(AdvancedRTSGameLayer advancedRTSGameLayer)
        {
        if ((JR.same(advancedRTSGameLayer, PrimaryWaypointHelper.getInstance().getWaypointLayer())) || (JR.same(advancedRTSGameLayer.getParentLayer(), this.associatedAdvancedRTSGameLayer.getParentLayer())))
        {
            if (!(this.targetList.contains(advancedRTSGameLayer)))
            {
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuilding(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer);
                if (advancedRTSGameLayer.isDestroyed())
                {
                    { JR.Throw(new JException(JR.cat("Trying to add a dead: ", JR.str(advancedRTSGameLayer)))); return; }
                }
                this.targetList.add(advancedRTSGameLayer);
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.addWaypointFromBuildingList(this.associatedAdvancedRTSGameLayer, advancedRTSGameLayer, this.targetList);
            }
        }
        }
    

        public override bool isWaypointListEmptyOrOnlyTargets()
        {
        return false;
        }
    

        public virtual bool insertWaypoint(int32 index, CollidableDestroyableDamageableLayer rtsLayer)
        {
        if (this.canInsertWaypoint(index, rtsLayer))
        {
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypoint(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName());
            if (rtsLayer.isDestroyed())
            {
                { JR.Throw(new JException(JR.cat("Trying to add a dead: ", JR.str(rtsLayer)))); return default; }
            }
            this.targetList.addAt(index, rtsLayer);
            this.associatedAdvancedRTSGameLayer.waypointLogHelperP.insertWaypointList(this.associatedAdvancedRTSGameLayer, index, rtsLayer, this.getName(), this.targetList);
            return true;
        }
        return false;
        }
    

        public virtual void move()
        {
        if (this.isMoving())
        {
            this.setMovingFromStopped(false);
        }
        else
        {
            this.setMovingFromStopped(true);
        }
        this.setMoving(false);
        }
    

        public virtual void setRandomGeographicMapCellHistory(BasicArrayList pathsList)
        {
        int32 size = pathsList.size();
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.setRandomGeographicMapCellHistoryList(this.associatedAdvancedRTSGameLayer, pathsList);
        if (size > 0)
        {
            BasicArrayList geographicMapCellPositionBasicArrayList = ((BasicArrayList)(Object)(BasicArrayListUtil.getInstance().getRandom(pathsList)));
            this.setGeographicMapCellHistoryPath(geographicMapCellPositionBasicArrayList);
        }
        }
    

        public virtual void setGeographicMapCellHistoryPath(BasicArrayList geographicMapCellPositionBasicArrayList)
        {
        this.lastPathGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        if (this.associatedAdvancedRTSGameLayer.showMoreCaptionStates)
        {
            this.associatedAdvancedRTSGameLayer.getCaptionAnimationHelper().update(this.unitWaypointStrings.PATHING, BasicColorFactory.getInstance().GREEN);
        }
        this.currentGeographicMapCellHistoryP.init();
        this.associatedAdvancedRTSGameLayer.init(this.currentGeographicMapCellHistoryP, geographicMapCellPositionBasicArrayList);
        this.setTrackingWaypoint(true);
        this.getCompleteTimeDelayHelper().setStartTimeTNT();
        }
    

        public virtual bool canInsertWaypoint(int32 index, CollidableDestroyableDamageableLayer rtsLayer)
        {
        if (this.targetList.size() > 4)
        {
        }
        else if (this.targetList.contains(rtsLayer))
        {
        }
        else
        {
            return true;
        }
        return false;
        }
    

        public virtual void addBuildingChase(AllBinaryLayer allbinaryLayer, GeographicMapCellPosition cellPosition)
        {
        }
    

        public virtual void moveAwayFromBuilding(BuildingLayer buildingLayer)
        {
        GeographicMapCellPosition geographicMapCellPosition = this.associatedAdvancedRTSGameLayer.getCurrentGeographicMapCellPosition();
        BasicArrayList list = buildingLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        if (list.contains(geographicMapCellPosition))
        {
            if (this.insertWaypoint(0, this.FAKE_WAYPOINT_LAYER))
            {
                this.associatedAdvancedRTSGameLayer.waypointLogHelperP.moveAwayFromBuilding(this.associatedAdvancedRTSGameLayer);
                this.setCurrentTargetLayerInterface(((CollidableDestroyableDamageableLayer)(Object)(this.FAKE_WAYPOINT_LAYER)));
                BasicArrayList pathsList = buildingLayer.getMoveOutOfBuildAreaPath(geographicMapCellPosition);
                this.associatedAdvancedRTSGameLayer.setClosestGeographicMapCellHistory(pathsList);
            }
        }
        }
    

        public override bool needToMove()
        {
        this.associatedAdvancedRTSGameLayer.waypointLogHelperP.needToMove(this.associatedAdvancedRTSGameLayer, this);
        if ((this.isTrackingWaypoint() || (JR.same(this.sensorAction, SensorActionFactory.getInstance().EVADE))) || ((!JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance())) && (this.getCurrentTargetDistance() >= (this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight()))))
        {
            this.repeatedToLong.setStartTimeTNT();
            return true;
        }
        if (this.repeatedToLong.isTimeTNT())
        {
            String message = JR.cat("Repeating too long: ", JR.str(this.getMovementLogicAsString()));
            ForcedLogUtil.log(message, this.associatedAdvancedRTSGameLayer);
        }
        return false;
        }
    

        public override String getMovementLogicAsString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("isTrackingWaypoint: ");
        stringBuffer.appendboolean(this.isTrackingWaypoint());
        stringBuffer.append_(" sensorAction: ");
        stringBuffer.append_(this.sensorAction.name);
        stringBuffer.append_(" getCurrentTargetLayerInterface: ");
        stringBuffer.append_(StringUtil.getInstance().toString(this.currentTargetLayerInterfaceP));
        if (!JR.same(this.currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer.getNullInstance()))
        {
            stringBuffer.append_(" Target Range: ");
            stringBuffer.appendint(this.getCurrentTargetDistance());
            stringBuffer.append_(" >= ");
            stringBuffer.appendint(this.longWeaponRange + this.currentTargetLayerInterfaceP.getHalfHeight());
        }
        return JR.toString(stringBuffer);
        }
    

        public virtual bool isMovingFromStopped()
        {
        return this.movingFromStopped;
        }
    

        public virtual void setMovingFromStopped(bool movingFromStopped)
        {
        this.movingFromStopped = movingFromStopped;
        }
    

        public override void setWaypointPathsList(BasicArrayList waypointPathsList)
        {
        this.waypointPathsListP = waypointPathsList;
        }
    

        public override BasicArrayList getWaypointPathsList()
        {
        return this.waypointPathsListP;
        }
    

        public virtual bool isMoving()
        {
        return this.moving;
        }
    

        public virtual void setMoving(bool moving)
        {
        this.moving = moving;
        }
    

        public override bool isTrackingWaypoint()
        {
        return this.trackingWaypoint;
        }
    

        public virtual BasicArrayList getPossibleTargetList()
        {
        return this.possibleTargetList;
        }
    

        public virtual void setLastPathGeographicMapCellPosition(GeographicMapCellPosition lastPathGeographicMapCellPosition)
        {
        this.lastPathGeographicMapCellPosition = lastPathGeographicMapCellPosition;
        }
    

        public virtual GeographicMapCellPosition getLastPathGeographicMapCellPosition()
        {
        return this.lastPathGeographicMapCellPosition;
        }
    

        public virtual void setCurrentPathGeographicMapCellPosition(GeographicMapCellPosition currentPathGeographicMapCellPosition)
        {
        this.currentPathGeographicMapCellPosition = currentPathGeographicMapCellPosition;
        }
    

        public override GeographicMapCellPosition getCurrentPathGeographicMapCellPosition()
        {
        return this.currentPathGeographicMapCellPosition;
        }
    

        public virtual void setSensorAction(SensorAction sensorAction)
        {
        this.sensorAction = sensorAction;
        }
    

        public virtual SensorAction getSensorAction()
        {
        return this.sensorAction;
        }
    

        public virtual void setCurrentTargetLayerInterface(CollidableDestroyableDamageableLayer currentTargetLayerInterface)
        {
        this.currentTargetLayerInterfaceP = currentTargetLayerInterface;
        }
    

        public override CollidableDestroyableDamageableLayer getCurrentTargetLayerInterface()
        {
        return this.currentTargetLayerInterfaceP;
        }
    

        public virtual void setCurrentTargetDistance(int32 currentTargetDistance)
        {
        this.currentTargetDistance = currentTargetDistance;
        }
    

        public virtual int32 getCurrentTargetDistance()
        {
        return this.currentTargetDistance;
        }
    

        public virtual TimeDelayHelper getCompleteTimeDelayHelper()
        {
        return this.completeTimeDelayHelper;
        }
    

        public override GeographicMapCellHistory getCurrentGeographicMapCellHistory()
        {
        return this.currentGeographicMapCellHistoryP;
        }
    

        public virtual void setTrackingWaypoint(bool trackingWaypoint)
        {
        this.trackingWaypoint = trackingWaypoint;
        }
    }
}

