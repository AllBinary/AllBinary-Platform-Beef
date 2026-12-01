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

    public class WaypointEventHandlerFactory
    {
        public static WaypointEventHandler[] eventHandlerArray;

        static this()
        {
            WaypointEventHandlerFactory.eventHandlerArray = new WaypointEventHandler[] (new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler(), new WaypointEventHandler());
        }

        public this()
        {
        }
    

        public static WaypointEventHandler getInstance(Group groupInterface)
        {
        int32 groupId = ((int32)(groupInterface.getGroupId()));
        return WaypointEventHandlerFactory.eventHandlerArray[groupId];
        }
    

        public static void removeAll()
        {
        for (int32 index = ((int32)WaypointEventHandlerFactory.eventHandlerArray.Count) - 1; index >= 0; index--)
        {
            WaypointEventHandlerFactory.eventHandlerArray[index].removeAllListeners();
        }
        }
    }
}

