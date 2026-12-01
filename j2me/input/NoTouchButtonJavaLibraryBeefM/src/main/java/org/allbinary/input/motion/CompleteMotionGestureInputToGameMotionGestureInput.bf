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

    public class CompleteMotionGestureInputToGameMotionGestureInput
    {
        public CommonStrings commonStrings;
        public static CompleteMotionGestureInputToGameMotionGestureInput instance;

        static this()
        {
            CompleteMotionGestureInputToGameMotionGestureInput.instance = new CompleteMotionGestureInputToGameMotionGestureInput();
        }

        public this()
        {
            this.jfields_CompleteMotionGestureInputToGameMotionGestureInput();
        }

        public void jfields_CompleteMotionGestureInputToGameMotionGestureInput()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static CompleteMotionGestureInputToGameMotionGestureInput getInstance()
        {
        return CompleteMotionGestureInputToGameMotionGestureInput.instance;
        }
    

        public virtual void init()
        {
        PreLogUtil.put("No Touch Button = No Compound Motion Gestures", this, this.commonStrings.INIT);
        }
    }
}

