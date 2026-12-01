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

    public class LockedFeatureNotificationUtil
    {
        public GameNotificationEvent gameNotificationEvent;
        public static LockedFeatureNotificationUtil instance;

        static this()
        {
            LockedFeatureNotificationUtil.instance = new LockedFeatureNotificationUtil();
        }

        public this()
        {
            this.jfields_LockedFeatureNotificationUtil();
        }

        public void jfields_LockedFeatureNotificationUtil()
        {
            this.gameNotificationEvent = new GameNotificationEvent(this, LicenseStrings.getInstance().LOCKED, SmallIntegerSingletonFactory.getInstance().getAt(3), BasicColorFactory.getInstance().RED, BooleanFactory.getInstance().FALSE);
        }
    

        public static LockedFeatureNotificationUtil getInstance()
        {
        return LockedFeatureNotificationUtil.instance;
        }
    

        public virtual void fire()
        {
        PrimaryPlayerQueueFactory.getInstance().add(ErrorSound.getInstance());
        GameNotificationEventHandler.getInstance().fireEvent(this.gameNotificationEvent);
        }
    

        public virtual void fireWithColor(BasicColor basicColor)
        {
        PrimaryPlayerQueueFactory.getInstance().add(ErrorSound.getInstance());
        this.gameNotificationEvent.setBasicColorP(basicColor);
        GameNotificationEventHandler.getInstance().fireEvent(this.gameNotificationEvent);
        }
    }
}

