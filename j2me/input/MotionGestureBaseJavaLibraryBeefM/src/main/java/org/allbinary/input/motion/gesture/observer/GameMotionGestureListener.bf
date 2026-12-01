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

    public class GameMotionGestureListener : MotionGestureEventListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BasicArrayList motionGestureCollection;
        public BasicArrayList touchGestureCollection;
        public CompleteMotionGestureListenerInterface signed;

        public void jfields_GameMotionGestureListener()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.motionGestureCollection = new BasicArrayListD();
            this.touchGestureCollection = new BasicArrayListD();
        }
    

        public this(CompleteMotionGestureListenerInterface signed)
        {
            this.jfields_GameMotionGestureListener();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.signed = signed;
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
        }
    

        public virtual void onUpMotionGestureEvent(MotionGestureEvent ev)
        {
        this.onMotionGestureEvent(ev);
        }
    

        public virtual void onDownMotionGestureEvent(MotionGestureEvent ev)
        {
        this.onMotionGestureEvent(ev);
        }
    

        public virtual void onLeftMotionGestureEvent(MotionGestureEvent ev)
        {
        this.onMotionGestureEvent(ev);
        }
    

        public virtual void onRightMotionGestureEvent(MotionGestureEvent ev)
        {
        this.onMotionGestureEvent(ev);
        }
    

        public virtual void onDiagonalDownRightMotionGestureEvent(MotionGestureEvent ev)
        {
        this.onMotionGestureEvent(ev);
        }
    

        public virtual void onDiagonalDownLeftMotionGestureEvent(MotionGestureEvent ev)
        {
        this.onMotionGestureEvent(ev);
        }
    

        public virtual void onDiagonalUpRightMotionGestureEvent(MotionGestureEvent ev)
        {
        this.onMotionGestureEvent(ev);
        }
    

        public virtual void onDiagonalUpLeftMotionGestureEvent(MotionGestureEvent ev)
        {
        this.onMotionGestureEvent(ev);
        }
    

        public virtual void onPressedMotionGestureEvent(MotionGestureEvent ev)
        {
        this.touchGestureCollection.add(ev.getMotionGesture());
        }
    

        public virtual void released(MotionGestureEvent ev)
        {
        {
            this.touchGestureCollection.add(ev.getMotionGesture());
            this.signed.onMotionGestureCompleted(this.touchGestureCollection);
            this.touchGestureCollection.clear();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append_(StringUtil.getInstance().toString(ev.getMotionGesture()));
            this.logUtil.put(JR.toString(stringBuffer), this, "release", e);
        }
        }
    

        public virtual void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
        {
        }
    

        public virtual void onMotionGestureEvent(MotionGestureEvent ev)
        {
        {
            MotionGestureInput motionGestureInput = ev.getMotionGesture();
            if (JR.same(motionGestureInput, TouchMotionGestureFactory.getInstance().PRESSED))
            {
                this.onPressedMotionGestureEvent(ev);
            }
            else if (JR.same(motionGestureInput, TouchMotionGestureFactory.getInstance().RELEASED))
            {
                this.released(ev);
            }
            else
            {
                this.motionGestureCollection.add(motionGestureInput);
                this.signed.onMotionGestureCompleted(this.motionGestureCollection);
                this.motionGestureCollection.clear();
                this.touchGestureCollection.clear();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.commonStrings.EXCEPTION_LABEL);
            stringBuffer.append_(StringUtil.getInstance().toString(ev.getMotionGesture()));
            this.logUtil.put(JR.toString(stringBuffer), this, "onMotionGestureEvent", e);
        }
        }
    }
}

