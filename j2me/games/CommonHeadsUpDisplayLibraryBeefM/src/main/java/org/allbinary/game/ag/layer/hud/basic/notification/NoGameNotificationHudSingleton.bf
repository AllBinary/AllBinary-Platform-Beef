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

    public class NoGameNotificationHudSingleton
    {
        public LogUtil logUtil;
        public GameNotificationHud gameNotificationHud;
        public static NoGameNotificationHudSingleton instance;

        static this()
        {
            NoGameNotificationHudSingleton.instance = new NoGameNotificationHudSingleton();
        }

        public void jfields_NoGameNotificationHudSingleton()
        {
            this.logUtil = LogUtil.getInstance();
            this.gameNotificationHud = GameNotificationHud.NULL_GAME_NOTIFICATION;
        }
    

        public static NoGameNotificationHudSingleton getInstance()
        {
        return NoGameNotificationHudSingleton.instance;
        }
    

        public this()
        {
            this.jfields_NoGameNotificationHudSingleton();
        {
            BasicHudFactory basicHudFactory = BasicHudFactory.getInstance();
            this.gameNotificationHud = new NoGameGameNotificationHud();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
        }
    

        public virtual GameNotificationHud getGameNotificationHud()
        {
        return this.gameNotificationHud;
        }
    }
}

