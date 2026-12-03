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

    public class BasicEmail : EmailInterface
    {
        public AbEmail email;
    

        public this(EmailInfo emailInfo, String to)
        {
        BasicEmailInfo basicEmailInfo = emailInfo.getBasicEmailInfo();
        this.email = new AbEmail(basicEmailInfo.getEmailServerConfigurationInterface().getSmtpServer(), basicEmailInfo.getEmailServerConfigurationInterface().getAccountName(), to, basicEmailInfo.getSubject(), basicEmailInfo.getTextBody(), emailInfo.getHtmlAttachment(), emailInfo.getContentBase());
        }
    

        public virtual Email getEmail()
        {
        return ((Email)(Object)(this.email.getEmail()));
        }
    

        public virtual MimeMessage getMimeMessage()
        {
        return this.email.getMimeMessage();
        }
    

        public virtual String getDebugInfo()
        {
        return this.email.getDebugInfo();
        }
    

        public virtual String log()
        {
        return this.email.log();
        }
    

        public virtual HashMap toHashMap()
        {
        return this.email.toHashMap();
        }
    

        public virtual Node toXmlNode(Document document)
        {
        return this.email.toXmlNode(document);
        }
    

        public virtual Document toXmlDoc()
        {
        return this.email.toXmlDoc();
        }
    }
}

