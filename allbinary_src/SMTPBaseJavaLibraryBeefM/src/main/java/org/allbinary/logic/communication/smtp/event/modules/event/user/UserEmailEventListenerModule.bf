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

    public class UserEmailEventListenerModule : UserEmailEventListenerInterface
    {
        public LogUtil logUtil;
        public UserInterface userInterface;

        public void jfields_UserEmailEventListenerModule()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(UserInterface userInterface)
        {
            this.jfields_UserEmailEventListenerModule();
        this.userInterface = userInterface;
        }
    

        public virtual void onEmailSendFailure(EmailEvent emailEvent)
        {
        String to = this.userInterface.getSecondaryEmail();
        BasicEmail email = new BasicEmail(emailEvent.getEmailInfo(), to);
        EmailQueueFactory.getInstance().offer(((EmailInterface)(Object)(email.getEmail())));
        }
    

        public virtual void onEmailSendRequest(EmailEvent emailEvent)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF(JR.cat("Add Email To Que For Sending: ", JR.str(JR.toString(emailEvent))), this, "onEmailSendRequest");
        }
        String to = this.userInterface.getMainEmail();
        BasicEmail email = new BasicEmail(emailEvent.getEmailInfo(), to);
        EmailQueueFactory.getInstance().offer(((EmailInterface)(Object)(email.getEmail())));
        }
    }
}

