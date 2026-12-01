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

    public class TransformDocument : TransformDocumentInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public Node baseNode;
        public Document document;

        public void jfields_TransformDocument()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_TransformDocument();
        {
            this.document = DomDocumentHelper.create();
            Node allbinaryNode = this.document.createElement("allbinary");
            this.baseNode = allbinaryNode;
            this.document.appendChild(this.baseNode);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.putF(this.log(), this, this.commonStrings.CONSTRUCTOR);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public virtual Node getBaseNode()
        {
        return this.baseNode;
        }
    

        public virtual Document getDoc()
        {
        return this.document;
        }
    

        public virtual String log()
        {
        StringMaker stringBuffer = new StringMaker();
        if (this.baseNode != null)
        {
            stringBuffer.append_("BaseNode: ");
            stringBuffer.append_(this.baseNode.getNodeName());
        }
        else
        {
            stringBuffer.append_("Log-Error: BaseNode is Null");
        }
        stringBuffer.append_("\nDocument: ");
        stringBuffer.append_(XmlDocumentHelper.toString(this.document));
        return JR.toString(stringBuffer);
        }
    }
}

