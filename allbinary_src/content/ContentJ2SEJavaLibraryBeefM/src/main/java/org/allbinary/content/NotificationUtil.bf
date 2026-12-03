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

    public class NotificationUtil
    {
        public NotificationManager notificationManager;
        public static NotificationUtil SINGLETON;

        static this()
        {
            NotificationUtil.SINGLETON = new NotificationUtil();
        }

        public this()
        {
            this.jfields_NotificationUtil();
        }

        public void jfields_NotificationUtil()
        {
            this.notificationManager = ((NotificationManager)(Object)(ResourceUtil.getInstance().getContext().getSystemService(Context.NOTIFICATION_SERVICE)));
        }
    

        public static NotificationUtil getInstance()
        {
        return NotificationUtil.SINGLETON;
        }
    

        public virtual void notify(Command command, String resource, String message)
        {
        Context context = ResourceUtil.getInstance().getContext();
        Intent intent = CommandUriAction.getInstance().getIntent(command);
        Object integer = ResourceUtil.getInstance().getResourceId(resource);
        Notification notification = new Notification(JR.intValue(integer), message, JSystem.currentTimeMillis());
        PendingIntent pendingIntent = PendingIntent.getActivity(context, 0, intent, 0);
        notification.setLatestEventInfo(context, command.getLabel(), message, pendingIntent);
        this.notificationManager.notify(TsUtil.getInstance().hashCode(command), notification);
        }
    }
}

