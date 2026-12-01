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

    public class ForcedLogUtil
    {

        public this()
        {
        }
    

        public static void log(String message, Object anyType)
        {
        {
            { JR.Throw(new JException(message)); return; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE(CommonStrings.getInstance().EXCEPTION, anyType, "log", e);
        }
        }
    }
}

