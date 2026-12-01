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

    public class CompleteMotionGestureInputEvent : AllBinaryEventObject, CompleteMotionGestureInputInterface
    {
        public LogUtil logUtil;
        public String name;
        public MotionGestureInput motionGestureInput;

        public void jfields_CompleteMotionGestureInputEvent()
        {
            this.logUtil = LogUtil.getInstance();
            this.name = StringUtil.getInstance().EMPTY_STRING;
            this.motionGestureInput = TouchMotionGestureFactory.getInstance().NO_MOTION;
        }
    

        public this(String name, MotionGestureInput motionGestureInput) : base(motionGestureInput)
        {
            this.jfields_CompleteMotionGestureInputEvent();
        
        this.setName(name);
        {
            this.setMotionGestureInput(motionGestureInput);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "InputToGameKeyEventAction", e);
        }
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setMotionGestureInput(MotionGestureInput motionGestureInput)
        {
        this.motionGestureInput = motionGestureInput;
        }
    

        public virtual MotionGestureInput getMotionGestureInput()
        {
        return this.motionGestureInput;
        }
    }
}

