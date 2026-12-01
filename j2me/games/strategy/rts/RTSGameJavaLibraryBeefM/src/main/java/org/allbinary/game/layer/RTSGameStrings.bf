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

    public class RTSGameStrings
    {
        public String DRAG_TO_SPOT;
        public String NOT_YOURS;
        public String NEW_UNIT;
        public String NEW_WAYPOINT;
        public String BUILDING;
        public String UPGRADE;
        public String DOWNGRADE;
        public String NO_MONEY;
        public String SPOT_TAKEN;
        public String BUILDING_COLLISION;
        public String STRUCTURE_TO_CLOSE;
        public String MAP_EDGE;
        public String ROAD_COLLISION;
        public String SELECT_BUILD_SPOT;
        public String BUILD_ON_PATH;
        public String DRAGGABLE;
        public static RTSGameStrings instance;

        static this()
        {
            RTSGameStrings.instance = new RTSGameStrings();
        }

        public this()
        {
            this.jfields_RTSGameStrings();
        }

        public void jfields_RTSGameStrings()
        {
            this.DRAG_TO_SPOT = "Please Drag";
            this.NOT_YOURS = "Not Yours";
            this.NEW_UNIT = "New Unit";
            this.NEW_WAYPOINT = "New Waypoint";
            this.BUILDING = "Building";
            this.UPGRADE = "Upgrading";
            this.DOWNGRADE = "Downgrading";
            this.NO_MONEY = "Not Enough Money";
            this.SPOT_TAKEN = "Spot Taken";
            this.BUILDING_COLLISION = "Building Collision";
            this.STRUCTURE_TO_CLOSE = "Building To Close";
            this.MAP_EDGE = "Map Edge";
            this.ROAD_COLLISION = "Road Collision";
            this.SELECT_BUILD_SPOT = "Select Build Spot";
            this.BUILD_ON_PATH = "Not On Path";
            this.DRAGGABLE = "Draggable";
        }
    

        public static RTSGameStrings getInstance()
        {
        return RTSGameStrings.instance;
        }
    }
}

