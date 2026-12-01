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

    public class LogUserEmailEventListenerModule : UserEmailEventListenerInterface
    {
        public LogUtil logUtil;

        public void jfields_LogUserEmailEventListenerModule()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_LogUserEmailEventListenerModule();
        }
    

        public virtual void onEmailSendRequest(EmailEvent userEmailInfoEvent)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            String message = JR.cat("Logging EmailEvent - Temporary Listener for debugging.\n\n", JR.str(JR.toString(userEmailInfoEvent)));
            this.logUtil.putF(message, this, "onEmailSendRequest");
        }
        }
    }
}

