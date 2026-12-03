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

    public class CompoundContextTransformInfoObjectConfig : GenericStoreTransformInfoObjectConfig
    {
        public LogUtil logUtil;

        public void jfields_CompoundContextTransformInfoObjectConfig()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface) : base(abeClientInformation, transformInfoInterface)
        {
            this.jfields_CompoundContextTransformInfoObjectConfig();
        
        }
    

        public this(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, Document document) : base(abeClientInformation, transformInfoInterface, document)
        {
            this.jfields_CompoundContextTransformInfoObjectConfig();
        
        this.setDocument(this.generate(this.toXmlDoc()));
        }
    

        public this(AbeClientInformationInterface abeClientInformation, TransformInfoInterface transformInfoInterface, String name, String type) : base(abeClientInformation, transformInfoInterface, name, type)
        {
            this.jfields_CompoundContextTransformInfoObjectConfig();
        
        this.setDocument(this.generate(this.toXmlDoc()));
        }
    

        public virtual String get()
        {
        String storeName = this.getTransformInfoInterface().getStoreName();
        TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(this.getTransformInfoInterface()));
        String templateNameOverride = StringUtil.getInstance().getNonNull(((String)(Object)(httpTransformInfoInterface.getPropertiesHashMap().get(TransformInfoData.getInstance().PARTIAL))));
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(storeName);
        stringBuffer.append_(templateNameOverride);
        stringBuffer.append_(CommonSeps.getInstance().SPACE);
        stringBuffer.append_(RootTransformInfoData.NAME);
        TransformInterface rootComponentInterface = TransformFactory.getInstance().getInstance(this.abeClientInformation, JR.toString(stringBuffer), this.getTransformInfoInterface());
        BasicArrayList viewVector = this.getTransformDomNodes();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Root View Called with: ", JR.str(viewVector.size())), this, "get(transformInfoInterface)");
        }
        String rootView = rootComponentInterface.view();
        String startXMLHeader = "<xsl:text disable-output-escaping=\"yes\" ><![CDATA[";
        String endXMLHeader = "]]></xsl:text>";
        int32 size = viewVector.size();
        for (int32 index = 0; index < size; index++)
        {
            TransformInfoDomNode objectConfigTransformInfoDomNode = ((TransformInfoDomNode)(Object)(viewVector.get(index)));
            String templateKey = objectConfigTransformInfoDomNode.getReplaceKey();
            TransformInterface componentInterface = TransformFactory.getInstance().getInstance(this.abeClientInformation, objectConfigTransformInfoDomNode.getTransformInfoInterface().getName(), this.getTransformInfoInterface());
            String replacementViewString = componentInterface.view();
            replacementViewString = DocumentToNode.convertDocumentToNodeString(replacementViewString);
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_(startXMLHeader);
            stringBuffer.append_(replacementViewString);
            stringBuffer.append_(endXMLHeader);
            String templateValue = JR.toString(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_("Replacing: ");
                stringBuffer.append_(templateKey);
                stringBuffer.append_(" with ");
                stringBuffer.append_(templateValue);
                this.logUtil.putF(JR.toString(stringBuffer), this, "get()");
            }
            Replace replace = new Replace(templateKey, templateValue);
            rootView = replace.all(rootView);
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("End: Result of a compound view: ", JR.str(rootView)), this, "get()");
        }
        return rootView;
        }
    

        public virtual InputStream createInputStream()
        {
        int8[] completeTemplateViewBytes = JString.getBytes(this.get());
        ByteArrayInputStream bais = new ByteArrayInputStream(completeTemplateViewBytes);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Template: ", JR.str(JString.toString(JString.newString(completeTemplateViewBytes)))), this, "createInputStream()");
        }
        return bais;
        }
    }
}

