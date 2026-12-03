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

    public class OverrideObjectConfigRootContextView : HttpStoreComponentView
    {
        public LogUtil logUtil;

        public void jfields_OverrideObjectConfigRootContextView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_OverrideObjectConfigRootContextView();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(transformInfoInterface.getName())), this, "OverrideObjectRootContextView()");
        }
        }
    

        public override String view()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("View Name: ", JR.str(this.getTransformInfoInterface().getName())), this, "view()");
            }
            TransformInfoInterface rootTransformInfoInterface = ((TransformInfoInterface)(Object)(new TransformInfoHttp(((TransformInfoHttp)(Object)(this.getTransformInfoInterface())))));
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.getTransformInfoInterface().getStoreName());
            stringBuffer.append_(CommonSeps.getInstance().SPACE);
            String nameStart = JR.toString(stringBuffer);
            if (JString.indexOf(this.getTransformInfoInterface().getName(), GeneratorTransformInfoData.NAME) > 0)
            {
                rootTransformInfoInterface.setName(JR.cat(JR.str(nameStart), JR.str(GeneratorTransformInfoData.NAME)));
            }
            else if (JString.indexOf(this.getTransformInfoInterface().getName(), RootTransformInfoData.NAME) > 0)
            {
                rootTransformInfoInterface.setName(JR.cat(JR.str(nameStart), JR.str(RootTransformInfoData.NAME)));
            }
            else
            {
                { JR.Throw(new JException("Override Currently Not Supported")); return default; }
            }
            Document overrideObjectConfigDocument = this.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Retrieved OverrideObjectConfig: ", JR.str(XmlDocumentHelper.toString(overrideObjectConfigDocument))), this, "view()");
            }
            TransformFactory transformFactory = TransformFactory.getInstance();
            TransformInterface rootComponentInterface = transformFactory.getInstance(this.abeClientInformation, rootTransformInfoInterface.getName(), rootTransformInfoInterface);
            TransformTemplateInterface transformTemplateInterface = ((TransformTemplateInterface)(Object)(rootComponentInterface));
            TransformInterface componentInterface = transformFactory.getInstance(this.abeClientInformation, transformTemplateInterface.getName(), rootComponentInterface.getTransformInfoInterface());
            TransformInfoObjectConfigInterface transformInfoObjectConfigInterface = TransformInfoObjectConfigAndManipulatorFactory.getInstance().getInstance(this.abeClientInformation, componentInterface.getTransformInfoInterface(), overrideObjectConfigDocument);
            componentInterface.getTransformInfoInterface().setObjectConfigInterface(transformInfoObjectConfigInterface);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Set OverrideObjectConfig: ", JR.str(JR.toString(componentInterface.getTransformInfoInterface().getObjectConfigInterface()))), this, "view()");
            }
            return componentInterface.view();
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

