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

    public class TransformHttpRequestDocument : TransformDocumentInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public Node baseNode;
        public Document document;
        public const String language = "en";
        public const String local = "US";

        public void jfields_TransformHttpRequestDocument()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(PageContext pageContext, WeblisketSession weblisketSession)
        {
            this.jfields_TransformHttpRequestDocument();
        {
            String contentType = AcceptableResponseGenerator.getInstance().get(((HttpServletRequest)(Object)(pageContext.getRequest())));
            this.document = DomDocumentHelper.create();
            Node contentTypeNode = this.document.createElement(contentType);
            Node languageTypeNode = this.document.createElement(TransformHttpRequestDocument.language);
            Node localTypeNode = this.document.createElement(TransformHttpRequestDocument.local);
            this.baseNode = localTypeNode;
            languageTypeNode.appendChild(localTypeNode);
            contentTypeNode.appendChild(languageTypeNode);
            this.document.appendChild(contentTypeNode);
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
    

        public this(SearchRequest searchRequest)
        {
            this.jfields_TransformHttpRequestDocument();
        {
            String contentType = searchRequest.getContentType();
            this.document = DomDocumentHelper.create();
            Node contentTypeNode = this.document.createElement(contentType);
            Node languageTypeNode = this.document.createElement(TransformHttpRequestDocument.language);
            Node localTypeNode = this.document.createElement(TransformHttpRequestDocument.local);
            this.baseNode = localTypeNode;
            languageTypeNode.appendChild(localTypeNode);
            contentTypeNode.appendChild(languageTypeNode);
            this.document.appendChild(contentTypeNode);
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

