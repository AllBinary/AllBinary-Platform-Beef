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

    public class NotificationBuilder
    {
        public static NotificationBuilder NULL_NOTIFICATION_BUILDER;

        static this()
        {
            NotificationBuilder.NULL_NOTIFICATION_BUILDER = new NotificationBuilder();
        }

        public this()
        {
        }
    

        public virtual Parcelable build(Context context, Command command, String message, Object integer, PendingIntent pendingIntent)
        {
        return NullParcelable.NULL_PARCELABLE;
        }
    }
}

