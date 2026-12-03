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

    public class EmailsNotUsed : DomNodeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BasicArrayList emailInfoVector;

        public void jfields_EmailsNotUsed()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_EmailsNotUsed();
        this.emailInfoVector = new BasicArrayListD();
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT))
            {
                this.logUtil.putF(this.commonStrings.START, this, "toXmlNode");
            }
            Node node = document.createElement(EmailData.NAME);
            int32 size = this.emailInfoVector.size();
            for (int32 index = 0; index < size; index++)
            {
                Email email = ((Email)(Object)(this.emailInfoVector.get(index)));
                Node emailNode = email.toXmlNode(document);
                if (emailNode != null)
                {
                    node.appendChild(emailNode);
                }
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENT))
            {
                this.logUtil.putF(this.commonStrings.END, this, "toXmlNode()");
            }
            return node;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlNode()", e);
            }
            String error = "Error Processing Order.  Please contact us if error persists.<p/>";
            return BasicErrorNodeUtil.get(document, error);
        }
        }
    }
}

