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

    public class GenericBodyCustomizerView : HttpStoreComponentView, DomNodeInterface
    {
        public LogUtil logUtil;
        public GenericBodyValidation body;
        public const String NAME = "None";

        public void jfields_GenericBodyCustomizerView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_GenericBodyCustomizerView();
        
        }
    

        public virtual void addDomNodeInterfaces()
        {
        this.addDomNodeInterface(((DomNodeInterface)(Object)(this.body)));
        this.addDomNodeInterface(((DomNodeInterface)(Object)(this)));
        }
    

        public virtual Node toXmlNode(Document document)
        {
        String pageName = TransformTemplateCustomizerUtil.getInstance().getPageNameHack(this.getTransformInfoInterface().getName(), this.getWeblisketSession().getStoreName());
        if (StringValidationUtil.getInstance().isEmpty(pageName))
        {
            pageName = GenericBodyCustomizerView.NAME;
        }
        return ModDomHelper.createNameValueNodes(document, PageData.getInstance().NAME, pageName);
        }
    

        public override String view()
        {
        {
            this.addDomNodeInterfaces();
            String success = XmlDocumentHelper.toString(this.getDoc());
            String result = new StoreTransformer(this.abeClientInformation, this.getTransformInfoInterface()).translate(success);
            return StringEscapeUtils.unescapeHtml3(result);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

