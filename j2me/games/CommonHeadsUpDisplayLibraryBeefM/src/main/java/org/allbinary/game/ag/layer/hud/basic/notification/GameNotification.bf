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

    public class GameNotification
    {
        public BasicArrayList stringList;
        public BasicArrayList timeList;
        public BasicArrayList colorList;
        public static GameNotificationEvent NULL_GAME_NOTIFICATION_EVENT;

        static this()
        {
            GameNotification.NULL_GAME_NOTIFICATION_EVENT = new GameNotificationEvent(NullUtil.getInstance().NULL_OBJECT, StringUtil.getInstance().EMPTY_STRING, JR.boxInteger(0), BasicColorFactory.getInstance().RED, BooleanFactory.getInstance().FALSE);
        }

        public this()
        {
            this.jfields_GameNotification();
        }

        public void jfields_GameNotification()
        {
            this.stringList = new BasicArrayListD();
            this.timeList = new BasicArrayListD();
            this.colorList = new BasicArrayListD();
        }
    

        public virtual void add(String string_, Object seconds, BasicColor basicColor)
        {
        if (!(this.stringList.contains(string_)))
        {
            this.stringList.add(string_);
            this.timeList.add(seconds);
            this.colorList.add(basicColor);
        }
        }
    

        public virtual void clear()
        {
        this.stringList.clear();
        this.timeList.clear();
        this.colorList.clear();
        }
    

        public virtual int32 getSize()
        {
        return this.stringList.size();
        }
    }
}

