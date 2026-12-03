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

    public class ReleaseTouchInputToGameKeyEventAction : GameKeyCompleteMotionGestureInputEvent
    {
        public GameKey NONE;
        public static Object instance;

        static this()
        {
            ReleaseTouchInputToGameKeyEventAction.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_ReleaseTouchInputToGameKeyEventAction()
        {
            this.NONE = GameKeyFactory.getInstance().NONE;
        }
    

        public static GameKeyCompleteMotionGestureInputEvent getInstance()
        {
        if (JR.same(ReleaseTouchInputToGameKeyEventAction.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            ReleaseTouchInputToGameKeyEventAction.instance = new ReleaseTouchInputToGameKeyEventAction();
        }
        return ((GameKeyCompleteMotionGestureInputEvent)(Object)(ReleaseTouchInputToGameKeyEventAction.instance));
        }
    

        public this() : base("Release Action", TouchMotionGestureFactory.getInstance().RELEASED, PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance().getInputMapping())
        {
            this.jfields_ReleaseTouchInputToGameKeyEventAction();
        
        {
            this.setGameKey(this.NONE);
            this.setGameKeyEvent(GameKeyEventFactory.getInstance().getInstanceForInput(this, this.NONE));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
        }
    

        public override void update()
        {
        }
    }
}

