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

    public class TechEventHandler : BasicEventHandler
    {
        public static TechEventHandler eventHandler;

        static this()
        {
            TechEventHandler.eventHandler = new TechEventHandler();
        }
    

        public this()
        {
        }
    

        public static TechEventHandler getInstance()
        {
        return TechEventHandler.eventHandler;
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        TechEventListenerInterface techEventListenerInterface = (((TechEventListenerInterface)(Object)(eventListenerInterface)));
        techEventListenerInterface.onTechEvent(eventObject);
        }
    }
}

