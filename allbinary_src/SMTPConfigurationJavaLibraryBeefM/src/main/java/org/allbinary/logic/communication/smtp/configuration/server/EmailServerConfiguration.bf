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

    public class EmailServerConfiguration : EmailServerConfigurationInterface
    {
        public LogUtil logUtil;
        public String accountName;
        public String password;
        public String smtpServer;

        public void jfields_EmailServerConfiguration()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_EmailServerConfiguration();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.START, this, commonStrings.CONSTRUCTOR);
        }
        this.setSmtpServer(StringUtil.getInstance().EMPTY_STRING);
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_EmailServerConfiguration();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.START, this, "EmailServerConfiguration(HashMap)");
        }
        this.setAccountName(((String)(Object)(hashMap.get(EmailServerConfigurationData.ACCOUNT))));
        this.setPassword(((String)(Object)(hashMap.get(EmailServerConfigurationData.PASSWORD))));
        this.setSmtpServer(((String)(Object)(hashMap.get(EmailServerConfigurationData.SERVER))));
        this.log();
        }
    

        public this(String account, String password, String server)
        {
            this.jfields_EmailServerConfiguration();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.START, this, "EmailServerConfiguration(HashMap)");
        }
        this.setAccountName(account);
        this.setPassword(password);
        this.setSmtpServer(server);
        this.log();
        }
    

        public virtual void setSmtpServer(String value)
        {
        this.smtpServer = value;
        }
    

        public virtual String getSmtpServer()
        {
        return this.smtpServer;
        }
    

        public virtual String getAccountName()
        {
        return this.accountName;
        }
    

        public virtual void setAccountName(String accountName)
        {
        this.accountName = accountName;
        }
    

        public virtual String getPassword()
        {
        return this.password;
        }
    

        public virtual void setPassword(String password)
        {
        this.password = password;
        }
    

        public virtual void log()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF(JR.toString(this), this, "EmailServerConfiguration");
        }
        }
    

        public override String toString()
        {
        return JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat("Email Server Configuration:\n", "Smtp Server: \n"), JR.str(this.getSmtpServer())), "\nAccount Name: "), JR.str(this.getAccountName())), "\nPassword: "), JR.str(this.getPassword()));
        }
    }
}

