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

    public class TouchJ2ME
    {
        public LogUtil logUtil;
        public int32 DEVICE_ID;
        public AllMotionRecognizer motionRecognizer;

        public void jfields_TouchJ2ME()
        {
            this.logUtil = LogUtil.getInstance();
            this.DEVICE_ID = 0;
            this.motionRecognizer = new AllMotionRecognizer();
        }
    

        public this()
        {
            this.jfields_TouchJ2ME();
        BasicMotionGesturesHandler motionGesturesHandler = this.motionRecognizer.getMotionGestureRecognizer().getMotionGesturesHandler();
        motionGesturesHandler.addListenerInterface(new GameMotionGestureListener(MotionGestureReceiveInterfaceFactory.getInstance()));
        }
    

        public virtual void pointerDragged(int32 x, int32 y)
        {
        {
            this.motionRecognizer.processDraggedMotionEvent(x, y, this.DEVICE_ID, 0);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "pointerDragged", e);
        }
        }
    

        public virtual void pointerPressed(int32 x, int32 y)
        {
        {
            this.motionRecognizer.processStartMotionEvent(x, y, this.DEVICE_ID, 0);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "pointerPressed", e);
        }
        }
    

        public virtual void pointerReleased(int32 x, int32 y)
        {
        {
            this.motionRecognizer.processEndMotionEvent(x, y, this.DEVICE_ID, 0);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "pointerReleased", e);
        }
        }
    }
}

