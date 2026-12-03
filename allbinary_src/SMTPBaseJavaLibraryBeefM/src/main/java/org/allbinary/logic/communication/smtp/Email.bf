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

    public class Email : EmailInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public MimeMessage msg;
        public Properties properties;
        public ByteArrayOutputStream bs;
        public bool isDebug;
        public const String DEBUG = "mail.debug";
        public const String SMTP_HOST = "mail.smtp.host";
        public const String SMTP_PORT = "mail.smtp.port";
        public const String SMTP_USER = "mail.smtp.user";
        public const String SMTP_RETURN_ADDRESS = "mail.from";
        public const String SMTP_LOCAL_HOST = "mail.smtp.localhost";

        public void jfields_Email()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(String from, String to, String subject, String server, String textBody, String htmlAttachment, String contentBase)
        {
            this.jfields_Email();
        this.isDebug = false;
        this.init(from, to, subject, server, textBody, htmlAttachment, contentBase);
        }
    

        public this(String from, String to, String subject, String server, String textBody, String htmlAttachment, String contentBase, bool isDebug)
        {
            this.jfields_Email();
        this.isDebug = isDebug;
        this.init(from, to, subject, server, textBody, htmlAttachment, contentBase);
        }
    

        public virtual void init(String from, String to, String subject, String server, String textBody, String htmlAttachment, String contentBase)
        {
        {
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            MimeBodyPart[] mimeBodyParts = new MimeBodyPart[((!(stringValidationUtil.isEmpty(htmlAttachment))) ? (2) : (1))];
            mimeBodyParts[0] = new MimeBodyPart();
            mimeBodyParts[0].setText(textBody);
            if (!(stringValidationUtil.isEmpty(htmlAttachment)))
            {
                InternetHeaders internetHeaders = new InternetHeaders();
                internetHeaders.addHeader("Content-Type", "text/html");
                if (!(stringValidationUtil.isEmpty(contentBase)))
                {
                    internetHeaders.addHeader("Content-Base", contentBase);
                }
                mimeBodyParts[1] = new MimeBodyPart(internetHeaders, JString.getBytes(htmlAttachment));
            }
            this.init(server, ((Authenticator)(Object)(null)), new InternetAddress[] (new InternetAddress(from)), new InternetAddress[] (new InternetAddress(to)), ((InternetAddress[])(Object)(null)), ((InternetAddress[])(Object)(null)), subject, mimeBodyParts);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "emailConstructor", e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public virtual void init(String server, Authenticator authenticator, InternetAddress[] addresses_from, InternetAddress[] addresses_to, InternetAddress[] addresses_cc, InternetAddress[] addresses_bcc, String subject, MimeBodyPart[] mimeBodyParts)
        {
        this.properties = new Properties();
        this.properties.put(Email.SMTP_HOST, server);
        {
            String hostName = StringUtil.getInstance().EMPTY_STRING;
            if (StringValidationUtil.getInstance().isEmpty(hostName))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR))
                {
                    this.logUtil.putF("Unable to get HostName so using fake", this, "init()");
                }
                this.properties.put(Email.SMTP_LOCAL_HOST, "FakeHostName");
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR))
            {
                this.logUtil.put("Continuing on Exception: Unable to get HostName", this, "init()", e);
            }
            this.properties.put(Email.SMTP_LOCAL_HOST, "FakeHostName");
        }
        if (this.isDebug)
        {
            this.properties.put(Email.DEBUG, "true");
        }
        Session session = Session.getInstance(this.properties, authenticator);
        if (this.isDebug)
        {
            session.setDebug(true);
            this.bs = new ByteArrayOutputStream();
            PrintStream printStream = new PrintStream(this.bs);
            session.setDebugOut(printStream);
        }
        this.msg = new MimeMessage(session);
        this.msg.addFrom(addresses_from);
        this.msg.setRecipients(Message.JStatic.RecipientType.TO, addresses_to);
        this.msg.setRecipients(Message.JStatic.RecipientType.CC, addresses_cc);
        this.msg.setRecipients(Message.JStatic.RecipientType.BCC, addresses_bcc);
        this.msg.setSubject(subject);
        MimeMultipart mimeMultipart = new MimeMultipart();
        for (int32 i = 0; i < ((int32)mimeBodyParts.Count); i++)
        {
            mimeMultipart.addBodyPart(mimeBodyParts[i]);
        }
        this.msg.setContent(mimeMultipart);
        }
    

        public virtual MimeMessage getMimeMessage()
        {
        return this.msg;
        }
    

        public virtual String getDebugInfo()
        {
        if (this.isDebug)
        {
            return JR.cat("More Logging Before This To Standard Out: ", JR.str(JString.newString(JR.toString(this.bs))));
        }
        else
        {
            return "Debugging Is Off";
        }
        }
    

        public virtual String log()
        {
        return JR.cat("\nHashMap: ", JR.str(JR.toString(this.toHashMap())));
        }
    

        public virtual HashMap toHashMap()
        {
        {
            HashMap hashMap = StdUtil.getInstance().createHashMap();
            hashMap.put(EmailData.SERVER, ((String)(Object)(this.properties.get(Email.SMTP_HOST))));
            Address[] addresses = this.msg.getFrom();
            if (addresses != null)
            {
                for (int32 index = 0; index < ((int32)addresses.Count); index++)
                {
                    hashMap.put(EmailData.FROM, JR.toString(addresses[index]));
                }
            }
            addresses = this.msg.getRecipients(Message.JStatic.RecipientType.TO);
            if (addresses != null)
            {
                for (int32 index = 0; index < ((int32)addresses.Count); index++)
                {
                    hashMap.put(EmailData.TO, JR.toString(addresses[index]));
                }
            }
            addresses = this.msg.getRecipients(Message.JStatic.RecipientType.CC);
            if (addresses != null)
            {
                for (int32 index = 0; index < ((int32)addresses.Count); index++)
                {
                    hashMap.put(EmailData.CC, JR.toString(addresses[index]));
                }
            }
            addresses = this.msg.getRecipients(Message.JStatic.RecipientType.BCC);
            if (addresses != null)
            {
                for (int32 index = 0; index < ((int32)addresses.Count); index++)
                {
                    hashMap.put(EmailData.BCC, JR.toString(addresses[index]));
                }
            }
            hashMap.put(EmailData.SUBJECT, this.msg.getSubject());
            MimeMultipart mimeMultipart = ((MimeMultipart)(Object)(this.msg.getContent()));
            if (mimeMultipart != null)
            {
                for (int32 index = 0; index < mimeMultipart.getCount(); index++)
                {
                    String content = ((String)(Object)(mimeMultipart.getBodyPart(index).getContent()));
                    hashMap.put(EmailData.CONTENT, content);
                }
            }
            return hashMap;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toHashMap()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = ModDomHelper.createNameValueNodes(document, EmailData.NAME, this.toHashMap());
        return node;
        }
    

        public virtual Document toXmlDoc()
        {
        { JR.Throw(new JException(CommonStrings.getInstance().NOT_IMPLEMENTED)); return default; }
        }
    }
}

