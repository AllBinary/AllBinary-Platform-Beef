// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2009 AllBinary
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

    public class BaseGameInputMotionEventProcessor : MotionEventProcessor
    {
        public CommonStrings commonStrings;
        public GameMotionGestureListener gameMotionGestureListener;

        public void jfields_BaseGameInputMotionEventProcessor()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_BaseGameInputMotionEventProcessor();
        this.gameMotionGestureListener = new GameMotionGestureListener(MotionGestureReceiveInterfaceFactory.getInstance());
        this.addListener();
        }
    

        public override void process(MotionEvent motionEvent)
        {
        }
    

        public virtual void addListener()
        {
        BasicMotionGesturesHandler motionGesturesHandler = BasicMotionGesturesHandler.getInstance();
        motionGesturesHandler.addListenerInterface(this.gameMotionGestureListener);
        }
    }
}

