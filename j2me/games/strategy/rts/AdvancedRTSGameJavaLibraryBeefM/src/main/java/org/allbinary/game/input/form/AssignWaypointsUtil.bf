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

    public class AssignWaypointsUtil
    {
        public LogUtil logUtil;
        public RTSLayerEvent WAYPOINT_EVENT;
        public static AssignWaypointsUtil instance;

        static this()
        {
            AssignWaypointsUtil.instance = new AssignWaypointsUtil();
        }

        public this()
        {
            this.jfields_AssignWaypointsUtil();
        }

        public void jfields_AssignWaypointsUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.WAYPOINT_EVENT = new RTSLayerEvent(NullPathFindingLayer.NULL_PATH_FINDING_LAYER);
        }
    

        public static AssignWaypointsUtil getInstance()
        {
        return AssignWaypointsUtil.instance;
        }
    

        public virtual void set(UnitLayer unitLayer, AdvancedRTSGameLayer ownerAdvancedRTSGameLayer)
        {
        {
            BasicArrayList list = ownerAdvancedRTSGameLayer.getWaypointBehavior().getOwnedWaypointList();
            UnitWaypointBehavior unitWaypointBehavior = ((UnitWaypointBehavior)(Object)(unitLayer.getWaypointBehavior()));
            for (int32 index = list.size() - 1; index >= 0; index--)
            {
                RTSLayer ownedWaypointLayer = ((RTSLayer)(Object)(list.get(index)));
                this.WAYPOINT_EVENT.setRtsLayer(ownedWaypointLayer);
                unitWaypointBehavior.onWaypointEvent(this.WAYPOINT_EVENT);
            }
            PathFindingLayerInterface waypointLayer = PrimaryWaypointHelper.getInstance().getWaypointLayer();
            if (!JR.same(waypointLayer, NullPathFindingLayer.NULL_PATH_FINDING_LAYER))
            {
                this.WAYPOINT_EVENT.setRtsLayer(waypointLayer);
                unitWaypointBehavior.onWaypointEvent(this.WAYPOINT_EVENT);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "set", e);
        }
        }
    }
}

