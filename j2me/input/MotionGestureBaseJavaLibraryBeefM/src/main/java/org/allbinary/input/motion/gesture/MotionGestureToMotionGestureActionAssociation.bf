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

    public class MotionGestureToMotionGestureActionAssociation
    {
        public BasicArrayList list;
        public CompleteMotionGestureInputEvent motionGestureAction;
    

        public this(BasicArrayList list, CompleteMotionGestureInputEvent commandAction)
        {
        this.list = list;
        this.motionGestureAction = commandAction;
        }
    

        public virtual BasicArrayList getMotionGesture()
        {
        return this.list;
        }
    

        public virtual void setMotionGestures(BasicArrayList list)
        {
        this.list = list;
        }
    

        public virtual CompleteMotionGestureInputEvent getCommandAction()
        {
        return this.motionGestureAction;
        }
    

        public virtual void setMotionGestureAction(CompleteMotionGestureInputEvent commandAction)
        {
        this.motionGestureAction = commandAction;
        }
    

        public virtual bool isMotionGestureArrayEquals(BasicArrayList aList)
        {
        int32 size = aList.size();
        if (this.list.size() != size)
        {
            return false;
        }
        for (int32 i = size - 1; i >= 0; i--)
        {
            if (aList.objectArray[i] != this.list.objectArray[i])
            {
                return false;
            }
        }
        return true;
        }
    }
}

