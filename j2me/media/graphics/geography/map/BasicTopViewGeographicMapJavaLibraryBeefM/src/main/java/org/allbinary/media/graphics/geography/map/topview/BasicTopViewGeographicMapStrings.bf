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

    public class BasicTopViewGeographicMapStrings
    {
        public String DEFAULT;
        public String OTHER;
        public String WALL;
        public String OFF_MAP;
        public String FLOOR;
        public String DOOR;
        public String STAIRS_UP;
        public String STAIRS_DOWN;
        public static BasicTopViewGeographicMapStrings instance;

        static this()
        {
            BasicTopViewGeographicMapStrings.instance = new BasicTopViewGeographicMapStrings();
        }

        public this()
        {
            this.jfields_BasicTopViewGeographicMapStrings();
        }

        public void jfields_BasicTopViewGeographicMapStrings()
        {
            this.DEFAULT = "Default";
            this.OTHER = "Other";
            this.WALL = "Wall";
            this.OFF_MAP = "OffMap";
            this.FLOOR = "Floor";
            this.DOOR = "Door";
            this.STAIRS_UP = "StairsUp";
            this.STAIRS_DOWN = "StairsDown";
        }
    

        public static BasicTopViewGeographicMapStrings getInstance()
        {
        return BasicTopViewGeographicMapStrings.instance;
        }
    }
}

