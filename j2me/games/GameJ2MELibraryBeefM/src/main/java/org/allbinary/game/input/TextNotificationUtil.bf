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

    public class TextNotificationUtil
    {
        public Object TWO;
        public Object FALSE;
        public GameNotificationEventHandler gameNotificationEventHandler;
        public static TextNotificationUtil instance;

        static this()
        {
            TextNotificationUtil.instance = new TextNotificationUtil();
        }

        public this()
        {
            this.jfields_TextNotificationUtil();
        }

        public void jfields_TextNotificationUtil()
        {
            this.TWO = SmallIntegerSingletonFactory.getInstance().getAt(2);
            this.FALSE = BooleanFactory.getInstance().FALSE;
            this.gameNotificationEventHandler = GameNotificationEventHandler.getInstance();
        }
    

        public static TextNotificationUtil getInstance()
        {
        return TextNotificationUtil.instance;
        }
    

        public virtual void fireError(String message)
        {
        PrimaryPlayerQueueFactory.getInstance().add(ErrorSound.getInstance());
        this.fire(message);
        }
    

        public virtual void fireNew(String message)
        {
        PrimaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
        this.fire(message);
        }
    

        public virtual void fireSuccess(String message)
        {
        PrimaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
        this.fire(message);
        }
    

        public virtual void fire(String message)
        {
        GameNotificationEvent gameNotificationEvent = new GameNotificationEvent(this, message, this.TWO, BasicColorFactory.getInstance().RED, this.FALSE);
        this.gameNotificationEventHandler.fireEvent(gameNotificationEvent);
        }
    }
}

