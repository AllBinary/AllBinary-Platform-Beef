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

    public class LeftTrackballInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent
    {
        public static Object instance;

        static this()
        {
            LeftTrackballInputToGameKeyEventAction.instance = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public static GameKeyCompleteMotionGestureInputEvent getInstance()
        {
        if (JR.same(LeftTrackballInputToGameKeyEventAction.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            LeftTrackballInputToGameKeyEventAction.instance = new LeftTrackballInputToGameKeyEventAction();
        }
        return ((GameKeyCompleteMotionGestureInputEvent)(Object)(LeftTrackballInputToGameKeyEventAction.instance));
        }
    

        public this() : base("Left Action", TrackballMotionGestureFactory.getInstance().LEFT, PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping())
        {
        
        }
    }
}

