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

    public class NoCompleteMotionGestureInputEventListener : CompleteMotionGestureInputEventListenerInterface
    {
        public static NoCompleteMotionGestureInputEventListener instance;

        static this()
        {
            NoCompleteMotionGestureInputEventListener.instance = new NoCompleteMotionGestureInputEventListener();
        }
    

        public this()
        {
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onCompleteMotionGestureInputEvent(CompleteMotionGestureInputEvent completeMotionGestureInputEvent)
        {
        }
    

        public static NoCompleteMotionGestureInputEventListener getInstance()
        {
        return NoCompleteMotionGestureInputEventListener.instance;
        }
    }
}

