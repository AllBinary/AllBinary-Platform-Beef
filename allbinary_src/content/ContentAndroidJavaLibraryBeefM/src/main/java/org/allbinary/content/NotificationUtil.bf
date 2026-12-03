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
        public LogUtil logUtil;
        public NotificationManager notificationManager;
        public NotificationBuilder notificationBuilder;
        public static NotificationUtil SINGLETON;

        static this()
        {
            NotificationUtil.SINGLETON = new NotificationUtil();
        }

        public void jfields_NotificationUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.notificationManager = ((NotificationManager)(Object)(ResourceUtil.getInstance().getContext().getSystemService(Context.NOTIFICATION_SERVICE)));
        }
    

        public static NotificationUtil getInstance()
        {
        return NotificationUtil.SINGLETON;
        }
    

        public this()
        {
            this.jfields_NotificationUtil();
        int32 SDK_VERSION = AndroidInfoFactory.getInstance().getVersion();
        if (SDK_VERSION > 22)
        {
            this.notificationBuilder = new NotificationBuilderAPI23();
        }
        else
        {
            this.notificationBuilder = NotificationBuilder.NULL_NOTIFICATION_BUILDER;
        }
        }
    

        public virtual void notify(Command command, String resource, String message)
        {
        Context context = ResourceUtil.getInstance().getContext();
        Intent intent = CommandUriAction.getInstance().getIntent(command);
        Object integer = ResourceUtil.getInstance().getResourceId(resource);
        int32 FLAG_IMMUTABLE = ((int32)((uint32)1 << 26));
        int32 SDK_VERSION = AndroidInfoFactory.getInstance().getVersion();
        PendingIntent pendingIntent = PendingIntent.getActivity(context, 0, intent, ((SDK_VERSION > 22) ? (FLAG_IMMUTABLE) : (0)));
        if (this.notificationBuilder == null)
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.NOT_IMPLEMENTED);
            return;
        }
        this.notificationBuilder.build(context, command, message, integer, pendingIntent);
        }
    }
}

