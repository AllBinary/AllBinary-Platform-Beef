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

    public class AbEmail : EmailInterface
    {
        public Email email;
    

        public this(String server, String from, String to, String subject, String textBody, String htmlAttachment, String contentBase)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR))
        {
            this.email = new Email(from, to, subject, server, textBody, htmlAttachment, contentBase, true);
        }
        else
        {
            this.email = new Email(from, to, subject, server, textBody, htmlAttachment, contentBase);
        }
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
    

        public virtual Email getEmail()
        {
        return ((Email)(Object)(this.email));
        }
    

        public virtual Document toXmlDoc()
        {
        return this.email.toXmlDoc();
        }
    }
}

