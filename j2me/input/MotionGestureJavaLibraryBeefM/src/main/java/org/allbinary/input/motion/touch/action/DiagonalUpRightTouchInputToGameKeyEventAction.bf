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

    public class DiagonalUpRightTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent
    {
        public static Object instance;

        static this()
        {
            DiagonalUpRightTouchInputToGameKeyEventAction.instance = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public static GameKeyCompleteMotionGestureInputEvent getInstance()
        {
        if (JR.same(DiagonalUpRightTouchInputToGameKeyEventAction.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            DiagonalUpRightTouchInputToGameKeyEventAction.instance = new DiagonalUpRightTouchInputToGameKeyEventAction();
        }
        return ((GameKeyCompleteMotionGestureInputEvent)(Object)(DiagonalUpRightTouchInputToGameKeyEventAction.instance));
        }
    

        public this() : base("Diagonal Up Right Action", TouchMotionGestureFactory.getInstance().DIAGONAL_UP_RIGHT, PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping())
        {
        
        }
    }
}

