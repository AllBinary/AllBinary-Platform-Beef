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

    public class AllMotionRecognizer
    {
        public int32 id;
        public static int32 index;

        static this()
        {
            AllMotionRecognizer.index = 0;
        }
    

        public this()
        {
        this.id = AllMotionRecognizer.index++;
        }
    

        public virtual void processStartMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        }
    

        public virtual void processEndMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        }
    

        public virtual void processDraggedMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        }
    

        public virtual void processMovedMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        }
    

        public virtual void processScrolledMotionEvent(int32 x, int32 y, int32 deviceId, int32 modifiers)
        {
        }
    

        public virtual int32 getId()
        {
        return this.id;
        }
    }
}

