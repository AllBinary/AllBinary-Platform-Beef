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

    public class GameNotificationHud : BasicHud, GameNotificationListenerInterface
    {
        public String METHOD_NAME;
        public GameNotificationEvent lastGameNotificationEvent;
        public static GameNotificationHud NULL_GAME_NOTIFICATION;

        static this()
        {
            GameNotificationHud.NULL_GAME_NOTIFICATION = new GameNotificationHud(BasicHudFactory.getInstance().TOPCENTER, BasicHudFactory.getInstance().HORIZONTAL, 0, BasicColorFactory.getInstance().RED);
        }

        public void jfields_GameNotificationHud()
        {
            this.METHOD_NAME = "onGameNotificationEvent";
            this.lastGameNotificationEvent = GameNotification.NULL_GAME_NOTIFICATION_EVENT;
        }
    

        public this(int32 location, int32 direction, int32 bufferZone, BasicColor basicColor) : base(location, direction, bufferZone, basicColor)
        {
            this.jfields_GameNotificationHud();
        
        }
    

        public override void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onGameNotificationEvent(GameNotificationEvent gameNotificationEvent)
        {
        if (!JR.same(this.lastGameNotificationEvent, gameNotificationEvent))
        {
            this.lastGameNotificationEvent = gameNotificationEvent;
            this.logUtil.putF(gameNotificationEvent.getString(), this, this.METHOD_NAME);
        }
        this.add(gameNotificationEvent.getString(), gameNotificationEvent.getSeconds(), gameNotificationEvent.getBasicColorP(), gameNotificationEvent.getPermanent());
        }
    

        public virtual void add(String string_, Object seconds, BasicColor basicColor, Object permanent)
        {
        }
    

        public virtual void processTick()
        {
        }
    

        public virtual void paint(Graphics graphics)
        {
        }
    

        public virtual void clear()
        {
        }
    }
}

