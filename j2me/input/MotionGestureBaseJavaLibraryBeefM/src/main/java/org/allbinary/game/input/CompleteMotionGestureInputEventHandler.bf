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

    public class CompleteMotionGestureInputEventHandler : BasicEventHandler
    {
        public BasicArrayList list;
        public static CompleteMotionGestureInputEventHandler SINGLETON;

        static this()
        {
            CompleteMotionGestureInputEventHandler.SINGLETON = new CompleteMotionGestureInputEventHandler();
        }

        public void jfields_CompleteMotionGestureInputEventHandler()
        {
            this.list = new BasicArrayListD();
        }
    

        public static CompleteMotionGestureInputEventHandler getInstance()
        {
        return CompleteMotionGestureInputEventHandler.SINGLETON;
        }
    

        public this()
        {
            this.jfields_CompleteMotionGestureInputEventHandler();
        }
    

        public virtual void addListener(CompleteMotionGestureInputEventListener completeMotionGestureInputEventListener)
        {
        if (!(this.list.contains(completeMotionGestureInputEventListener)))
        {
            this.list.add(completeMotionGestureInputEventListener);
        }
        }
    

        public override void removeAllListeners()
        {
        this.list.clear();
        base.removeAllListeners();
        }
    

        public override void removeListener(EventListenerInterface eventListenerInterface)
        {
        this.list.remove(eventListenerInterface);
        base.removeListener(eventListenerInterface);
        }
    

        public override void fireEvent(AllBinaryEventObject eventObject)
        {
        for (int32 index = this.list.size(); (--index) >= 0; )
        {
            {
                CompleteMotionGestureInputEventListener completeMotionGestureInputEventListener = ((CompleteMotionGestureInputEventListener)(Object)(this.list.objectArray[index]));
                completeMotionGestureInputEventListener.onCompleteMotionGestureInputEvent(((CompleteMotionGestureInputEvent)(Object)(eventObject)));
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        base.fireEvent(eventObject);
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        CompleteMotionGestureInputEventListenerInterface completeMotionGestureInputEventListenerInterface = ((CompleteMotionGestureInputEventListenerInterface)(Object)(eventListenerInterface));
        completeMotionGestureInputEventListenerInterface.onCompleteMotionGestureInputEvent(((CompleteMotionGestureInputEvent)(Object)(eventObject)));
        }
    }
}

