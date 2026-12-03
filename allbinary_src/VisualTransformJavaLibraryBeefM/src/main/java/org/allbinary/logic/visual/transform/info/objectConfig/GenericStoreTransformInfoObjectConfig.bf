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

    public class GenericStoreTransformInfoObjectConfig : TransformInfoObjectConfig
    {
        public LogUtil logUtil;
        public AbeClientInformationInterface abeClientInformation;

        public void jfields_GenericStoreTransformInfoObjectConfig()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_GenericStoreTransformInfoObjectConfig();
        
        this.abeClientInformation = abeClientInformation;
        }
    

        public this(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, Document document) : base(transformInfoInterface, document)
        {
            this.jfields_GenericStoreTransformInfoObjectConfig();
        
        this.abeClientInformation = abeClientInformation;
        this.setDocument(this.generate(this.toXmlDoc()));
        }
    

        public this(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, String name, String type) : base(transformInfoInterface, name, type)
        {
            this.jfields_GenericStoreTransformInfoObjectConfig();
        
        this.abeClientInformation = abeClientInformation;
        this.setDocument(this.generate(this.toXmlDoc()));
        }
    

        public virtual Document generate(Document objectConfigDocument)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("TransformInfo: ");
            if (this.getTransformInfoInterface() != null)
            {
                stringBuffer.append_(this.getTransformInfoInterface().getName());
            }
            else
            {
                stringBuffer.append_("No Owner!?#@");
            }
            this.logUtil.putF(JR.toString(stringBuffer), this, "generate()");
        }
        TransformInfoHttp transformInfoHttpStoreInterface = ((TransformInfoHttp)(Object)(this.getTransformInfoInterface()));
        String objectConfigDocumentString = XmlDocumentHelper.toString(objectConfigDocument);
        HashMap replaceHashMap = this.createReplaceHashMap(transformInfoHttpStoreInterface, objectConfigDocumentString);
        return this.generate(objectConfigDocumentString, replaceHashMap);
        }
    

        public HashMap createReplaceHashMap(TransformInfoHttp transformInfoHttpStoreInterface, String objectConfigDocumentString)
        {
        String storeName = transformInfoHttpStoreInterface.getStoreName();
        HashMap hashMap = this.createHashMap(transformInfoHttpStoreInterface, objectConfigDocumentString);
        TransformInfoObjectConfigData transformInfoObjectConfigData = TransformInfoObjectConfigData.getInstance();
        hashMap.put(JR.cat(JR.str(transformInfoObjectConfigData.VARKEY), JR.str(StoreFrontData.getInstance().NAME)), storeName);
        String pageName = TransformTemplateCustomizerUtil.getInstance().getPageNameHack(this.getTransformInfoInterface().getName(), storeName);
        hashMap.put(JR.cat(JR.str(transformInfoObjectConfigData.VARKEY), JR.str(TransformInfoData.getInstance().PARTIAL)), pageName);
        return hashMap;
        }
    

        public HashMap createHashMap(TransformInfoHttp transformInfoHttpStoreInterface, String objectConfigDocumentString)
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        String storeName = transformInfoHttpStoreInterface.getStoreName();
        HashMap propertiesHashMap = transformInfoHttpStoreInterface.getPropertiesHashMap();
        String templateNameOverride = StringUtil.getInstance().getNonNull(((String)(Object)(propertiesHashMap.get(TransformInfoData.getInstance().PARTIAL))));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("TemplateNameOverride: ", JR.str(templateNameOverride)), this, "generate()");
        }
        StringMaker templateNameStringBuffer = new StringMaker();
        templateNameStringBuffer.append_(storeName);
        templateNameStringBuffer.append_(templateNameOverride);
        templateNameStringBuffer.append_(CommonSeps.getInstance().SPACE);
        templateNameStringBuffer.append_(RootTransformInfoData.NAME);
        String templateNameKey = JR.cat(JR.str(TransformInfoObjectConfigData.getInstance().VARKEY), JR.str(TransformInfoData.getInstance().OWNER));
        if (JString.indexOf(objectConfigDocumentString, templateNameKey) != (-1))
        {
            TransformTemplateInterface templateInterface = TransformTemplateFactory.getInstance().getInstance(this.abeClientInformation, JR.toString(templateNameStringBuffer), transformInfoHttpStoreInterface.getPropertiesHashMap(), transformInfoHttpStoreInterface.getPageContext());
            String selectedTemplate = templateInterface.getName();
            hashMap.put(templateNameKey, selectedTemplate);
        }
        return hashMap;
        }
    

        public Document generate(String objectConfigDocumentString, HashMap hashMap)
        {
        Replace replace = new Replace(hashMap);
        Document newObjectConfigDocument = DomDocumentHelper.create(replace.all(objectConfigDocumentString));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Final ObjectConfig: ", JR.str(XmlDocumentHelper.toString(newObjectConfigDocument))), this, "generate()");
        }
        return newObjectConfigDocument;
        }
    }
}

