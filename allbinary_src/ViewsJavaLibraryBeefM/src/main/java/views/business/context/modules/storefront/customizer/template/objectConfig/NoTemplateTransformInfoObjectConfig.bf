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

    public class NoTemplateTransformInfoObjectConfig : TransformInfoObjectConfig
    {
        public LogUtil logUtil;

        public void jfields_NoTemplateTransformInfoObjectConfig()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_NoTemplateTransformInfoObjectConfig();
        
        }
    

        public this(TransformInfoInterface transformInfoInterface, Document document) : base(transformInfoInterface, document)
        {
            this.jfields_NoTemplateTransformInfoObjectConfig();
        
        this.setDocument(this.generate(this.toXmlDoc()));
        }
    

        public this(TransformInfoInterface transformInfoInterface, String name, String type) : base(transformInfoInterface, name, type)
        {
            this.jfields_NoTemplateTransformInfoObjectConfig();
        
        this.setDocument(this.generate(this.toXmlDoc()));
        }
    

        public virtual Document generate(Document objectConfigDocument)
        {
        String docString = XmlDocumentHelper.toString(objectConfigDocument);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Initial ObjectConfig: ", JR.str(docString)), this, "generate()");
        }
        String storeName = this.getTransformInfoInterface().getStoreName();
        String viewName = this.getTransformInfoInterface().getName();
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        String VARKEY = TransformInfoObjectConfigData.getInstance().VARKEY;
        hashMap.put(JR.cat(JR.str(VARKEY), JR.str(StoreFrontData.getInstance().NAME)), storeName);
        hashMap.put(JR.cat(JR.str(VARKEY), JR.str(TransformInfoData.getInstance().OWNER)), viewName);
        String pageName = TransformTemplateCustomizerUtil.getInstance().getPageNameHack(this.getTransformInfoInterface().getName(), this.getTransformInfoInterface().getStoreName());
        hashMap.put(JR.cat(JR.str(VARKEY), JR.str(TransformInfoData.getInstance().PARTIAL)), pageName);
        Replace replace = new Replace(hashMap);
        Document newObjectConfigDocument = DomDocumentHelper.create(replace.all(docString));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Final ObjectConfig: ", JR.str(XmlDocumentHelper.toString(newObjectConfigDocument))), this, "generate()");
        }
        return newObjectConfigDocument;
        }
    }
}

