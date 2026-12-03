// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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

    public class BoundsChangeEventHandler : BasicEventHandler
    {
        public static BasicEventHandler SINGLETON;

        static this()
        {
            BoundsChangeEventHandler.SINGLETON = new BoundsChangeEventHandler();
        }
    

        public this()
        {
        }
    

        public static BasicEventHandler getInstance()
        {
        return BoundsChangeEventHandler.SINGLETON;
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        BoundsChangeEventListener boundsChangeEventListener = ((BoundsChangeEventListener)(Object)(eventListenerInterface));
        boundsChangeEventListener.onBoundsChangeEvent(((BoundsChangeEvent)(Object)(eventObject)));
        }
    }
}

