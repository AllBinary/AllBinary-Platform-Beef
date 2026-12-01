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

    public class EventStrings
    {
        public String PERFORMANCE_MESSAGE;
        public String TOTAL_LISTENERS;
        public String LISTENER_LABEL;
        public String FIRE_EVENT;
        public static EventStrings instance;

        static this()
        {
            EventStrings.instance = new EventStrings();
        }

        public this()
        {
            this.jfields_EventStrings();
        }

        public void jfields_EventStrings()
        {
            this.PERFORMANCE_MESSAGE = "Use Custom onEvent Methods for needed optimization";
            this.TOTAL_LISTENERS = "Total Listeners: ";
            this.LISTENER_LABEL = " Listener: ";
            this.FIRE_EVENT = "fireEvent";
        }
    

        public static EventStrings getInstance()
        {
        return EventStrings.instance;
        }
    }
}

