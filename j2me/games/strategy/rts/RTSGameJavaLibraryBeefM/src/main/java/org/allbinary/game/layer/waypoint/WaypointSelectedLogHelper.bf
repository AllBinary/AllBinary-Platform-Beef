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

    public class WaypointSelectedLogHelper : WaypointLogHelper
    {
        public LogUtil logUtil;
        public CommonSeps commonSeps;
        public StringUtil stringUtil;
        public static WaypointSelectedLogHelper instanceC;

        static this()
        {
            WaypointSelectedLogHelper.instanceC = new WaypointSelectedLogHelper();
        }

        public this()
        {
            this.jfields_WaypointSelectedLogHelper();
        }

        public void jfields_WaypointSelectedLogHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.stringUtil = StringUtil.getInstance();
        }
    

        public static WaypointSelectedLogHelper getInstance()
        {
        return WaypointSelectedLogHelper.instanceC;
        }
    

        public override void onWaypointEvent(PathFindingLayerInterface associatedAdvancedRTSGameLayer, PathFindingLayerInterface advancedRTSGameLayer)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(" onWaypointEvent: ");
        stringBuffer.append_(advancedRTSGameLayer.getName());
        if (advancedRTSGameLayer.getParentLayer() != null)
        {
            stringBuffer.append_(" With Parent: ");
            stringBuffer.append_(advancedRTSGameLayer.getParentLayer().getName());
        }
        this.logUtil.putF(JR.toString(stringBuffer), this, "onWaypointEvent");
        }
    

        public override void addWaypointFromBuilding(PathFindingLayerInterface associatedAdvancedRTSGameLayer, PathFindingLayerInterface advancedRTSGameLayer)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(" Adding Waypoint: ");
        stringBuffer.append_(advancedRTSGameLayer.getName());
        if (advancedRTSGameLayer.getParentLayer() != null)
        {
            stringBuffer.append_(" With Parent: ");
            stringBuffer.append_(advancedRTSGameLayer.getParentLayer().getName());
        }
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: onWaypointEvent");
        }
    

        public override void addWaypointFromBuildingList(PathFindingLayerInterface associatedAdvancedRTSGameLayer, PathFindingLayerInterface advancedRTSGameLayer, BasicArrayList list)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(" Waypoints: ");
        stringBuffer.append_(this.stringUtil.toString(list));
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: onWaypointEvent");
        }
    

        public override void insertWaypoint(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int32 index, CollidableDestroyableDamageableLayer rtsLayer, String waypointName)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(waypointName);
        stringBuffer.append_(" Insert: ");
        stringBuffer.append_(rtsLayer.getName());
        stringBuffer.append_(" for Waypoint: ");
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: insertWaypoint");
        }
    

        public override void insertWaypointList(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int32 index, CollidableDestroyableDamageableLayer rtsLayer, String waypointName, BasicArrayList list)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(waypointName);
        stringBuffer.append_(" Insert: ");
        stringBuffer.append_(rtsLayer.getName());
        stringBuffer.append_(" Waypoints: ");
        stringBuffer.append_(this.stringUtil.toString(list));
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: insertWaypoint");
        }
    

        public override void setRandomGeographicMapCellHistoryList(PathFindingLayerInterface associatedAdvancedRTSGameLayer, BasicArrayList pathsList)
        {
        int32 size = pathsList.size();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(CommonLabels.getInstance().START);
        stringBuffer.appendint(size);
        stringBuffer.append_(" -> ");
        stringBuffer.append_(this.stringUtil.toString(pathsList));
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: setRandomGeographicMapCellHistory");
        }
    

        public override void moveAwayFromBuilding(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" Trying to move away from building")), this, "selected: moveAwayFromBuilding");
        }
    

        public override void needToMove(PathFindingLayerInterface associatedAdvancedRTSGameLayer, WaypointBehaviorBase unitWaypointBehavior)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(unitWaypointBehavior.getMovementLogicAsString())), this, "needToMove");
        }
    

        public override void setRandomGeographicMapCellHistory(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" pathsList is null")), this, "setRandomGeographicMapCellHistory");
        }
    

        public override void setCurrentPathGeographicMapCellPosition(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition existingCurrentPathGeographicMapCellPosition, GeographicMapCellPosition currentPathGeographicMapCellPosition)
        {
        if (existingCurrentPathGeographicMapCellPosition == null)
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" currentPathGeographicMapCellPosition: ").append_(this.stringUtil.toString(currentPathGeographicMapCellPosition))), this, "setCurrentPathGeographicMapCellPosition");
        }
        }
    

        public override void setNextUnvisitedPathGeographicMapCellPosition(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition existingNextUnvisitedPathGeographicMapCellPosition, GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition)
        {
        if (!JR.same(existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition))
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" nextUnvisitedPathGeographicMapCellPosition: ").append_(this.stringUtil.toString(nextUnvisitedPathGeographicMapCellPosition))), this, "setNextUnvisitedPathGeographicMapCellPosition");
        }
        }
    }
}

