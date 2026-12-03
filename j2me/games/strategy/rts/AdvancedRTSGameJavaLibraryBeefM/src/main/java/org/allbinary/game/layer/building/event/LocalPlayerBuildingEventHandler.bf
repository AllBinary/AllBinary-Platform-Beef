// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot  
namespace AllBinary
{

    public class LocalPlayerBuildingEventHandler : BasicEventHandler
    {
        public static LocalPlayerBuildingEventHandler eventHandler;

        static this()
        {
            LocalPlayerBuildingEventHandler.eventHandler = new LocalPlayerBuildingEventHandler();
        }
    

        public this()
        {
        }
    

        public static LocalPlayerBuildingEventHandler getInstance()
        {
        return LocalPlayerBuildingEventHandler.eventHandler;
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        BuildingEventListenerInterface buildingEventListenerInterface = (((BuildingEventListenerInterface)(Object)(eventListenerInterface)));
        buildingEventListenerInterface.onBuildingEvent(((RTSLayerEvent)(Object)(eventObject)));
        }
    }
}

