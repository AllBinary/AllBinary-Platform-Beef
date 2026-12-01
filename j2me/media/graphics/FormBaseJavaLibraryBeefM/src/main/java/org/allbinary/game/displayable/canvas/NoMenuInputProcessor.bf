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

    public class NoMenuInputProcessor : BasicMenuInputProcessor
    {
        public static NoMenuInputProcessor SINGLETON;

        static this()
        {
            NoMenuInputProcessor.SINGLETON = new NoMenuInputProcessor();
        }
    

        public static NoMenuInputProcessor getInstance()
        {
        return NoMenuInputProcessor.SINGLETON;
        }
    

        public this() : base(BasicArrayListUtil.getInstance().getImmutableInstance(), -1, NullCanvas.NULL_CANVAS)
        {
        
        }
    

        public override void onDownGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        }
    

        public override void onUpGameKeyEvent(GameKeyEvent gameKeyEvent)
        {
        }
    

        public override void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
        {
        }
    }
}

