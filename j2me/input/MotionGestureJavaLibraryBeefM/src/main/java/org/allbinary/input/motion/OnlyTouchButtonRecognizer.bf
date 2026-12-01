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

    public class OnlyTouchButtonRecognizer : MotionRecognizer
    {
        public TouchButtonRecognizer touchButtonRecognizer;
        public bool touchButtonProcessing;

        public void jfields_OnlyTouchButtonRecognizer()
        {
            this.touchButtonProcessing = false;
        }
    

        public this()
        {
            this.jfields_OnlyTouchButtonRecognizer();
        this.touchButtonRecognizer = new TouchButtonRecognizer();
        }
    

        public override void processStartMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        if (this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId))
        {
            this.touchButtonProcessing = true;
        }
        }
    

        public override void processEndMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        if (this.touchButtonProcessing)
        {
            this.touchButtonProcessing = false;
        }
        if (this.touchButtonRecognizer.releaseTouchButtonInput(x, y, deviceId))
        {
            return;
        }
        }
    

        public override void processDraggedMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        if (this.touchButtonProcessing)
        {
            this.touchButtonRecognizer.pressTouchButtonInput(x, y, deviceId);
        }
        }
    }
}

