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

    public class InsertCustomizerValidationView : HttpStoreComponentView, ValidationComponentInterface
    {
        public LogUtil logUtil;
        public String viewName;

        public void jfields_InsertCustomizerValidationView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_InsertCustomizerValidationView();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(transformInfoInterface.getName())), this, this.commonStrings.CONSTRUCTOR);
        }
        HashMap requestHashMap = new RequestParams(this.getPageContext()).toHashMap();
        this.viewName = ((String)(Object)(requestHashMap.get(TransformInfoData.getInstance().NAME)));
        }
    

        public virtual Object isValid()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF("Started Validation", this, this.commonStrings.IS_VALID);
            }
            Object isValid = true;
            if (StringValidationUtil.getInstance().isEmpty(this.viewName))
            {
                isValid = false;
            }
            else
            {
                NoTemplateTransformInfoObjectConfig objectConfig = new NoTemplateTransformInfoObjectConfig(this.getTransformInfoInterface(), this.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc());
                BasicArrayList componentVector = objectConfig.getGroupTransforms();
                int32 size = componentVector.size();
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_("Pointing ");
                    stringBuffer.appendint(componentVector.size());
                    stringBuffer.append_(" Components");
                    this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
                }
                for (int32 index = 0; index < size; index++)
                {
                    TransformInfo transformInfo = ((TransformInfo)(Object)(componentVector.get(index)));
                    String transformInfoName = transformInfo.getName();
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                    {
                        this.logUtil.putF(JR.cat("Setting Template Component with ViewName: ", JR.str(transformInfoName)), this, this.commonStrings.IS_VALID);
                    }
                    TransformInterface componentInterface = TransformFactory.getInstance().getInstance(this.abeClientInformation, transformInfoName, this.getTransformInfoInterface());
                    InsertTemplateCustomizerTransformInfoObjectConfig templateViewObjectConfig = new InsertTemplateCustomizerTransformInfoObjectConfig(componentInterface.getTransformInfoInterface(), componentInterface.getTransformInfoInterface().getObjectConfigInterface().toXmlDoc());
                    String storeName = this.getTransformInfoInterface().getStoreName();
                    int32 endIndex = JString.indexOf(this.viewName, storeName) + JString.length(storeName);
                    String storePrepend = JString.substring(this.viewName, 0, endIndex);
                    String viewNamePostfix = JString.substring(this.viewName, endIndex, JString.length(this.viewName));
                    StringMaker newViewNameStringBuffer = new StringMaker();
                    newViewNameStringBuffer.append_(storePrepend);
                    CommonSeps commonSeps = CommonSeps.getInstance();
                    TransformInfosData transformInfosData = TransformInfosData.getInstance();
                    if (JString.indexOf(transformInfoName, transformInfosData.SMALL_PREVIEW) >= 0)
                    {
                        newViewNameStringBuffer.append_(commonSeps.SPACE);
                        newViewNameStringBuffer.append_(transformInfosData.SMALL_PREVIEW);
                    }
                    else if (JString.indexOf(transformInfoName, transformInfosData.PREVIEW) >= 0)
                    {
                        newViewNameStringBuffer.append_(commonSeps.SPACE);
                        newViewNameStringBuffer.append_(transformInfosData.PREVIEW);
                    }
                    newViewNameStringBuffer.append_(commonSeps.SPACE);
                    newViewNameStringBuffer.append_(viewNamePostfix);
                    if (JString.indexOf(transformInfoName, GeneratorTransformInfoData.NAME) >= 0)
                    {
                        newViewNameStringBuffer.append_(commonSeps.SPACE);
                        newViewNameStringBuffer.append_(GeneratorTransformInfoData.NAME);
                    }
                    String newViewName = JR.toString(newViewNameStringBuffer);
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                    {
                        StringMaker stringBuffer = new StringMaker();
                        stringBuffer.append_("Template Component: ");
                        stringBuffer.append_(transformInfoName);
                        stringBuffer.append_("\n Now Pointing To View Name: ");
                        stringBuffer.append_(newViewName);
                        this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
                    }
                    templateViewObjectConfig.set(newViewName);
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                    {
                        StringMaker stringBuffer = new StringMaker();
                        stringBuffer.append_("Template Component: ");
                        stringBuffer.append_(transformInfoName);
                        stringBuffer.append_("\n with ObjectConfig: ");
                        stringBuffer.append_(JR.toString(templateViewObjectConfig));
                        this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
                    }
                    componentInterface.getTransformInfoInterface().setObjectConfigInterface(templateViewObjectConfig);
                    HashMap updatedTransformInfoHashMap = componentInterface.getTransformInfoInterface().toHashMap();
                    TransformInfoEntityBuilder.getInstance().update(updatedTransformInfoHashMap);
                }
            }
            return isValid;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to validate", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Error: Template Name Is Empty.");
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Getting Validation Info";
        }
        }
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public override String view()
        {
        return ValidationOnlyTempUtil.getInstance().view(this);
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

