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

    public class RollRightOrientationInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent
    {
        public static Object instance;

        static this()
        {
            RollRightOrientationInputToGameKeyEventAction.instance = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public static GameKeyCompleteMotionGestureInputEvent getInstance()
        {
        if (JR.same(RollRightOrientationInputToGameKeyEventAction.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            RollRightOrientationInputToGameKeyEventAction.instance = new RollRightOrientationInputToGameKeyEventAction();
        }
        return ((GameKeyCompleteMotionGestureInputEvent)(Object)(RollRightOrientationInputToGameKeyEventAction.instance));
        }
    

        public this() : base("Roll Right Action", OrientationMotionGestureFactory.getInstance().ROLL_RIGHT, PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping())
        {
        
        }
    }
}

