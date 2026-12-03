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

    public class PageValidationView : PageView, ValidationComponentInterface
    {
        public LogUtil logUtil;

        public void jfields_PageValidationView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_PageValidationView();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(transformInfoInterface.getName())), this, "PageViewValidation()");
        }
        }
    

        public virtual Object isValid()
        {
        {
            Object isValid = true;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            TransformInfoEntity transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance();
            TransformInfoObjectConfigInterface pageObjectConfigInterface = this.getTransformInfoInterface().getObjectConfigInterface();
            BasicArrayList allViewsToBeModifiedVector = pageObjectConfigInterface.getGroupTransforms();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Views To Be Modified: ", JR.str(allViewsToBeModifiedVector.size())), this, "get(transformInfoInterface)");
            }
            int32 size = allViewsToBeModifiedVector.size();
            for (int32 index = 0; index < size; index++)
            {
                TransformInfo transformInfoInterface = ((TransformInfo)(Object)(allViewsToBeModifiedVector.get(index)));
                String viewNameOfViewToBeModified = transformInfoInterface.getName();
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_(this.getTransformInfoInterface().getName());
                    stringBuffer.append_(" is modifying view: ");
                    stringBuffer.append_(viewNameOfViewToBeModified);
                    this.logUtil.putF(JR.toString(stringBuffer), this, "insert()");
                }
                TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(this.getTransformInfoInterface()));
                TransformInfoInterface specifiedTransformInfoInterface = transformInfoEntityInterface.get(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext());
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_(this.getTransformInfoInterface().getName());
                    stringBuffer.append_(" is adding data to view: ");
                    stringBuffer.append_(viewNameOfViewToBeModified);
                    this.logUtil.putF(JR.toString(stringBuffer), this, "insert()");
                }
                HashMap hashMap = StdUtil.getInstance().createHashMap();
                String title = JString.substring(specifiedTransformInfoInterface.getName(), JString.length(this.getTransformInfoInterface().getStoreName()));
                if (JString.compareTo(title, "index") == 0)
                {
                    hashMap.put(TitleData.getInstance().TEXT, JR.cat(JR.str(this.getTransformInfoInterface().getStoreName()), " - Home Page"));
                }
                else
                {
                    hashMap.put(TitleData.getInstance().TEXT, JR.cat(JR.cat(JR.str(this.getTransformInfoInterface().getStoreName()), " -"), JR.str(title)));
                }
                PageValidation pageValidation = new PageValidation(hashMap);
                if (JR.same(pageValidation.isValid(), false))
                {
                    isValid = false;
                }
                if (JR.same(isValid, true))
                {
                    Document document = DomDocumentHelper.create();
                    document.appendChild(pageValidation.toXmlNode(document));
                    String documentString = XmlDocumentHelper.toString(document);
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                    {
                        StringMaker stringBuffer = new StringMaker();
                        stringBuffer.append_(viewNameOfViewToBeModified);
                        stringBuffer.append_(" is changing data in ");
                        stringBuffer.append_(JR.toString(specifiedTransformInfoInterface.getDataFilePath()));
                        stringBuffer.append_(" to the following data:\n");
                        stringBuffer.append_(documentString);
                        this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
                    }
                    CustomizerUtil.getInstance().write(specifiedTransformInfoInterface, documentString);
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
            TransformInfoEntity transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance();
            TransformInfoObjectConfigInterface objectConfig = this.getTransformInfoInterface().getObjectConfigInterface();
            TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(this.getTransformInfoInterface()));
            BasicArrayList allViewsToBeModifiedVector = objectConfig.getGroupTransforms();
            int32 size = allViewsToBeModifiedVector.size();
            for (int32 index = 0; index < size; index++)
            {
                TransformInfo transformInfoInterface = ((TransformInfo)(Object)(allViewsToBeModifiedVector.get(index)));
                String viewNameOfViewToBeModified = transformInfoInterface.getName();
                TransformInfoInterface specifiedTransformInfoInterface = transformInfoEntityInterface.get(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext());
                HashMap hashMap = StdUtil.getInstance().createHashMap();
                String title = JString.substring(specifiedTransformInfoInterface.getName(), JString.length(this.getTransformInfoInterface().getStoreName()));
                if (JString.compareTo(title, "index") == 0)
                {
                    hashMap.put(TitleData.getInstance().TEXT, JR.cat(JR.str(this.getTransformInfoInterface().getStoreName()), " - Home Page"));
                }
                else
                {
                    hashMap.put(TitleData.getInstance().TEXT, JR.cat(JR.cat(JR.str(this.getTransformInfoInterface().getStoreName()), " -"), JR.str(title)));
                }
                PageValidation pageValidation = new PageValidation(hashMap);
                if (JR.same(pageValidation.isValid(), false))
                {
                    stringBuffer.append_(JR.cat("TransformInfo Name for PageValidation:", JR.str(specifiedTransformInfoInterface.getName())));
                    stringBuffer.append_(JR.cat("PageValidation:", JR.str(hashMap)));
                    stringBuffer.append_(JR.cat("PageValidation Info:", JR.str(pageValidation.validationInfo())));
                }
            }
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "An auto generated page name was invalid.";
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
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

