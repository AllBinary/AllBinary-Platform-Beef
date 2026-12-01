// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class UnitWaypointStrings
    {
        public String PATHING;
        public String WANDERING;
        public String THINKING;
        public String THINKING_ABOUT_TARGET;
        public String TARGET;
        public String KILL;
        public String STOP;
        public String WAYPOINT_DESTROYED_SHORT;
        public String WAYPOINT_DESTROYED;
        public String ALL_VISITED_SHORT;
        public String ALL_VISITED;
        public String ALREADY_THERE_SHORT;
        public String ALREADY_THERE;
        public String NEXT_PATH_NODE;
        public String _ALL_VISITED_SHORT;
        public String _ALREADY_THERE_SHORT;
        public String VISITED_MOST_OF_THE_PATH;
        public String RETURNING_AS_WAYPOINT_PATH_LIST;
        public static UnitWaypointStrings instance;

        static this()
        {
            UnitWaypointStrings.instance = new UnitWaypointStrings();
        }

        public this()
        {
            this.jfields_UnitWaypointStrings();
        }

        public void jfields_UnitWaypointStrings()
        {
            this.PATHING = "Pathing";
            this.WANDERING = "Order?";
            this.THINKING = "Thinking";
            this.THINKING_ABOUT_TARGET = "Hmmm";
            this.TARGET = "Target";
            this.KILL = "Kill!";
            this.STOP = "Stop";
            this.WAYPOINT_DESTROYED_SHORT = "Uh Oh";
            this.WAYPOINT_DESTROYED = "Waypoint Destroyed";
            this.ALL_VISITED_SHORT = "Arrived";
            this.ALL_VISITED = "All Visited";
            this.ALREADY_THERE_SHORT = "Again?";
            this.ALREADY_THERE = "Already There";
            this.NEXT_PATH_NODE = JR.cat(JR.str(CommonLabels.getInstance().NEXT), " Path Node");
            this._ALL_VISITED_SHORT = " Arrived";
            this._ALREADY_THERE_SHORT = " Again?";
            this.VISITED_MOST_OF_THE_PATH = " visited most of the path";
            this.RETURNING_AS_WAYPOINT_PATH_LIST = " returning as waypointPathsList was runningWaypointPathList";
        }
    

        public static UnitWaypointStrings getInstance()
        {
        return UnitWaypointStrings.instance;
        }
    }
}

