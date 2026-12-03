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

    public class LastDisplayChangeEventHandler : BasicEventHandler
    {
        public static LastDisplayChangeEventHandler SINGLETON;

        static this()
        {
            LastDisplayChangeEventHandler.SINGLETON = new LastDisplayChangeEventHandler();
        }
    

        public static LastDisplayChangeEventHandler getInstance()
        {
        return LastDisplayChangeEventHandler.SINGLETON;
        }
    

        public this()
        {
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        DisplayChangeEventListener displayChangeEventListener = (((DisplayChangeEventListener)(Object)(eventListenerInterface)));
        displayChangeEventListener.onDisplayChangeEvent(((DisplayChangeEvent)(Object)(eventObject)));
        }
    }
}

