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

    public class WaypointPathRunnable : WaypointPathRunnableBase
    {
        public LogUtil logUtil;

        public void jfields_WaypointPathRunnable()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_WaypointPathRunnable();
        }
    

        public override void run()
        {
        {
            this.pathFindingLayer.getWaypointRunnableLogHelper().start(this.pathFindingLayer);
            WaypointBehaviorBase waypointBehavior = this.pathFindingLayer.getWaypointBehavior();
            GeographicMapCellPosition geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition == null)
            {
                { JR.Throw(new JException("Should never be running here")); return; }
            }
            waypointBehavior.setWaypointPathsList(this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsListRunnable(geographicMapCellPosition));
            this.pathFindingLayer.getWaypointRunnableLogHelper().end(this.pathFindingLayer);
            Thread.sleep((((int64)(15))) + (this.priorityP * 2));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
        }
        }
    

        public override bool isDone()
        {
        return true;
        }
    }
}

