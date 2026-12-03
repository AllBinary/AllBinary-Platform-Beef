// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class Waypoint2SelectedLogHelper : Waypoint2LogHelper
    {
        public LogUtil logUtil;
        public CommonSeps commonSeps;
        public PositionStrings positionStrings;
        public StringUtil stringUtil;
        public String ENEMY_POSSIBLE_TARGET;
        public String CLOSE_RANGE;
        public String SENSOR_RANGE;
        public String ONLY_TARGETS;
        public String SHORTER_THAN_CURRENT_TARGET_DISTANCE;
        public String CURRENT_TARGET_DESTROYED;
        public String CURRENT_TARGET_NOT_AVAILABLE;
        public String PROCESS_POSSIBLE_TARGET;
        public static Waypoint2SelectedLogHelper instanceC;

        static this()
        {
            Waypoint2SelectedLogHelper.instanceC = new Waypoint2SelectedLogHelper();
        }

        public this()
        {
            this.jfields_Waypoint2SelectedLogHelper();
        }

        public void jfields_Waypoint2SelectedLogHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.positionStrings = PositionStrings.getInstance();
            this.stringUtil = StringUtil.getInstance();
            this.ENEMY_POSSIBLE_TARGET = " Enemy Possible Target: ";
            this.CLOSE_RANGE = "closeRange: ";
            this.SENSOR_RANGE = " sensorRange: ";
            this.ONLY_TARGETS = " Only Targets: ";
            this.SHORTER_THAN_CURRENT_TARGET_DISTANCE = " isShorterThanCurrentTargetDistance: ";
            this.CURRENT_TARGET_DESTROYED = " isCurrentTargetDestroyed: ";
            this.CURRENT_TARGET_NOT_AVAILABLE = " isCurrentTargetNotAvailable: ";
            this.PROCESS_POSSIBLE_TARGET = "selected: processPossibleTarget1";
        }
    

        public static Waypoint2LogHelper getInstance()
        {
        return Waypoint2SelectedLogHelper.instanceC;
        }
    

        public override void initRange(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int32 closeRange, int32 sensorRange)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(this.CLOSE_RANGE);
        stringBuffer.appendint(closeRange);
        stringBuffer.append_(this.SENSOR_RANGE);
        stringBuffer.appendint(sensorRange);
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: initRange");
        }
    

        public override void processPossibleTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, PathFindingLayerInterface layerInterface, int32 anotherTargetDistance, bool isShorterThanCurrentTargetDistance, bool isCurrentTargetDestroyed)
        {
        if (waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets() && waypointBehaviorBase.isInSensorRange(((CollidableDestroyableDamageableLayer)(Object)(layerInterface)), anotherTargetDistance))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
            stringBuffer.append_(this.ONLY_TARGETS);
            stringBuffer.appendboolean(waypointBehaviorBase.isWaypointListEmptyOrOnlyTargets());
            stringBuffer.append_(this.SHORTER_THAN_CURRENT_TARGET_DISTANCE);
            stringBuffer.appendboolean(isShorterThanCurrentTargetDistance);
            stringBuffer.append_(this.CURRENT_TARGET_DESTROYED);
            stringBuffer.appendboolean(isCurrentTargetDestroyed);
            stringBuffer.append_(this.CURRENT_TARGET_NOT_AVAILABLE);
            stringBuffer.appendboolean((waypointBehaviorBase.getCurrentTargetLayerInterface() == null));
            this.logUtil.putF(JR.toString(stringBuffer), this, this.PROCESS_POSSIBLE_TARGET);
        }
        }
    

        public override void processSetTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, PathFindingLayerInterface layerInterface, int32 anotherTargetDistance)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(waypointBehaviorBase.getCurrentTargetingStateString());
        stringBuffer.append_(this.ENEMY_POSSIBLE_TARGET);
        stringBuffer.append_(layerInterface.getName());
        stringBuffer.append_(" anotherTargetDistance: ");
        stringBuffer.appendint(anotherTargetDistance);
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: processPossibleTarget2");
        }
    

        public override void processPossibleTargetCloser(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, PathFindingLayerInterface layerInterface, int32 anotherTargetDistance)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(waypointBehaviorBase.getCurrentTargetingStateString());
        stringBuffer.append_(this.ENEMY_POSSIBLE_TARGET);
        stringBuffer.append_(layerInterface.getName());
        stringBuffer.append_(" anotherTargetDistance: ");
        stringBuffer.appendint(anotherTargetDistance);
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: processPossibleTarget3");
        }
    

        public override void setTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, PathFindingLayerInterface layerInterface, int32 anotherTargetDistance)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(waypointBehaviorBase.getName());
        stringBuffer.append_(" targeting: ");
        stringBuffer.append_(layerInterface.getName());
        stringBuffer.append_(" at: ");
        stringBuffer.appendint(anotherTargetDistance);
        stringBuffer.append_(" instead of: ");
        stringBuffer.append_(waypointBehaviorBase.getCurrentTargetingStateString());
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: setTarget");
        }
    

        public override void setTargetPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF("Target Destroyed", this, "selected: setTargetPath");
        }
    

        public override void setTargetPathIgnoreNewPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(" Set Path To Target: ");
        stringBuffer.append_(waypointBehaviorBase.getCurrentTargetLayerInterface().getName());
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(this.stringUtil.toString(waypointBehaviorBase.getCurrentTargetLayerInterface()));
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: setTargetPath");
        }
    

        public override void processWaypoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase, PathFindingLayerInterface targetLayer, int32 size)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(" Size: ");
        stringBuffer.appendint(size);
        stringBuffer.append_(" Waypoint: ");
        stringBuffer.append_(targetLayer.getName());
        stringBuffer.append_(" Target: ");
        stringBuffer.append_(this.stringUtil.toString(waypointBehaviorBase.getCurrentTargetLayerInterface()));
        stringBuffer.append_(" isTrackingWaypoint: ");
        stringBuffer.appendboolean(waypointBehaviorBase.isTrackingWaypoint());
        stringBuffer.append_(" WaypointOverridesAttacking: ");
        stringBuffer.appendboolean(waypointBehaviorBase.isWaypointOverridesAttacking());
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: processWaypoint");
        }
    

        public override void processWaypointTracked(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase waypointBehaviorBase)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(" currentPathGeographicMapCellPosition: ");
        stringBuffer.append_(this.stringUtil.toString(waypointBehaviorBase.getCurrentPathGeographicMapCellPosition()));
        stringBuffer.append_(" nextUnvisitedPathGeographicMapCellPosition: ");
        stringBuffer.append_(this.stringUtil.toString(waypointBehaviorBase.getNextUnvisitedPathGeographicMapCellPosition()));
        stringBuffer.append_(" Tracked: ");
        stringBuffer.append_(this.stringUtil.toString(waypointBehaviorBase.getCurrentGeographicMapCellHistory().getTracked()));
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: processWaypoint");
        }
    

        public override void processWaypointTrackedVisit(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition geographicMapCellPosition)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(" Visited: ");
        stringBuffer.append_(this.stringUtil.toString(geographicMapCellPosition));
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: processWaypoint");
        }
    

        public override void processWaypointTrackedWithoutProgress(PathFindingLayerInterface associatedAdvancedRTSGameLayer, String reason)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(reason)), this, "turnTo");
        }
    

        public override void wander(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(associatedAdvancedRTSGameLayer.getName(), this, "wander");
        }
    

        public override void targetDestroyed(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" Target Destroyed")), this, "selected: processTargeting");
        }
    

        public override void processTargeting(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int32 dx, int32 dy)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: processTargeting");
        }
    

        public override void processTargetingNonWayPoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int32 dx, int32 dy)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(" Targeting Non Waypoint ");
        stringBuffer.append_(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: processTargeting");
        }
    

        public override void removeWaypoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, PathFindingLayerInterface waypointLayer, String reason)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(unitWaypointBehavior2.getName());
        stringBuffer.append_(" remove: ");
        stringBuffer.append_(waypointLayer.getName());
        stringBuffer.append_(" because: ");
        stringBuffer.append_(reason);
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: removeWaypoint");
        }
    

        public override void removeWaypointList(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior2, BasicArrayList list)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(unitWaypointBehavior2.getName());
        stringBuffer.append_(" Waypoints: ");
        stringBuffer.append_(this.stringUtil.toString(list));
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: removeWaypoint");
        }
    

        public override void removeWaypointClear(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" Clearing removed waypoint")), this, "selected: removeWaypoint");
        }
    

        public override void clearTarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" Cleared Target")), this, "selected: clearTarget");
        }
    

        public override void addWaypointFromUser(PathFindingLayerInterface associatedAdvancedRTSGameLayer, PathFindingLayerInterface advancedRTSGameLayer)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(" Adding Waypoint to Selected: ");
        stringBuffer.append_(advancedRTSGameLayer.getName());
        if (advancedRTSGameLayer.getParentLayer() != null)
        {
            stringBuffer.append_(" With Parent: ");
            stringBuffer.append_(advancedRTSGameLayer.getParentLayer().getName());
        }
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: onWaypointEvent");
        }
    

        public override void targetMovedSoRetarget(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" - target moved so retargeting")), this, "turnTo");
        }
    }
}

