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

    public class NewPasswordEmail
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public AbeClientInformationInterface abeClientInformation;
        public UserInterface userInterface;
        public String newPassword;

        public void jfields_NewPasswordEmail()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(AbeClientInformationInterface abeClientInformation, UserInterface userInterface, String newPassword)
        {
            this.jfields_NewPasswordEmail();
        this.abeClientInformation = abeClientInformation;
        this.userInterface = userInterface;
        this.newPassword = newPassword;
        }
    

        public virtual void process()
        {
        this.notifyStoreAdmin();
        this.notifyUser();
        }
    

        public void notifyStoreAdmin()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
            {
                this.logUtil.putF("notifyStoreAdmin", this, "notifyStoreAdmin");
            }
            String emailSubject = JR.cat("New Password For User: ", JR.str(this.userInterface.getUserName()));
            String emailBody = JR.cat("New Password: ", JR.str(this.newPassword));
            BasicEmailInfo basicEmailInfo = ((BasicEmailInfo)(Object)(new AdminEmailInfo(emailSubject, emailBody)));
            EmailInfo emailInfo = new EmailInfo(basicEmailInfo);
            UserEmailEventHandler adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.NEWPASSWORD);
            adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.NEWPASSWORD, emailInfo);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "emailAdmin", e);
            }
        }
        }
    

        public void notifyUser()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
            {
                this.logUtil.putF("Email User", this, "notifyUser()");
            }
            String subject = "New Password";
            String body = JR.cat("New Password: ", JR.str(this.newPassword));
            BasicEmailInfo basicEmailInfo = ((BasicEmailInfo)(Object)(new AdminEmailInfo(subject, body)));
            EmailInfo emailInfo = new EmailInfo(basicEmailInfo);
            UserEmailEventHandler userEmailEventHandler = UserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.NEWPASSWORD, this.userInterface);
            userEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.NEWPASSWORD, emailInfo);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "notifyUser", e);
            }
            { JR.Throw(e); return; }
        }
        }
    }
}

