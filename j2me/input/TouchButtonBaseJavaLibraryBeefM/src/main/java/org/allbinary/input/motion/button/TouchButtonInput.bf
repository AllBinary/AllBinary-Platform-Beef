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

    public class TouchButtonInput : Input, GameKeyEventSourceInterface
    {
        public LogUtil logUtil;
        public GameKeyEventFactory gameKeyEventFactory;
        public int32 TOUCH_BUTTON_SOURCE_ID;
        public GameKeyEvent gameKeyEvent;

        public void jfields_TouchButtonInput()
        {
            this.logUtil = LogUtil.getInstance();
            this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
            this.TOUCH_BUTTON_SOURCE_ID = this.gameKeyEventFactory.TOUCH_BUTTON_SOURCE_ID;
            this.gameKeyEvent = GameKeyEvent.NONE;
        }
    

        public this(int32 id, String name) : base(id, name)
        {
            this.jfields_TouchButtonInput();
        
        InputFactory inputFactory = InputFactory.getInstance();
        inputFactory.add(this.getId(), this);
        }
    

        public void update(InputToGameKeyMapping inputToGameKeyMapping)
        {
        {
            GameKey gameKey = inputToGameKeyMapping.getInstance(this.getId());
            this.gameKeyEvent = this.gameKeyEventFactory.getInstanceForInput(this, gameKey);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.UPDATE, e);
        }
        }
    

        public int32 getSourceId()
        {
        return this.TOUCH_BUTTON_SOURCE_ID;
        }
    

        public GameKeyEvent getGameKeyEvent()
        {
        return this.gameKeyEvent;
        }
    }
}

