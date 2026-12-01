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

    public class BasicEmailInfo
    {
        public LogUtil logUtil;
        public String subject;
        public String textBody;
        public EmailServerConfigurationInterface emailServerConfigurationInterface;

        public void jfields_BasicEmailInfo()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String subject, String textBody)
        {
            this.jfields_BasicEmailInfo();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.subject = subject;
        this.textBody = textBody;
        }
    

        public virtual String getSubject()
        {
        return this.subject;
        }
    

        public virtual String getTextBody()
        {
        return this.textBody;
        }
    

        public virtual EmailServerConfigurationInterface getEmailServerConfigurationInterface()
        {
        return this.emailServerConfigurationInterface;
        }
    

        public virtual void setEmailServerConfigurationInterface(EmailServerConfigurationInterface emailServerConfigurationInterface)
        {
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(JR.toString(this.getEmailServerConfigurationInterface()));
        stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        stringBuffer.append_("Subject: \n");
        stringBuffer.append_(this.getSubject());
        stringBuffer.append_("\nText Body: \n");
        stringBuffer.append_(this.getTextBody());
        return JR.toString(stringBuffer);
        }
    

        public virtual void init()
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    }
}

