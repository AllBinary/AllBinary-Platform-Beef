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

    public class EditThemeValidationView : ThemeCustomizerView, ValidationComponentInterface
    {
        public LogUtil logUtil;

        public void jfields_EditThemeValidationView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_EditThemeValidationView();
        
        }
    

        public virtual Object isValid()
        {
        {
            Object isValid = true;
            CategoryFactoryInterface categoryFactoryInterface = new StoreThemeCategoryFactory(this.getTransformInfoInterface());
            CategoryLoaderInterface categoryLoaderInterface = CategoryLoaderFactory.getInstance(categoryFactoryInterface);
            StoreThemeCategoryInterface rootStoreThemeCategoryInterface = ((StoreThemeCategoryInterface)(Object)(categoryFactoryInterface.getRootInstance()));
            StoreThemeCategoryInterface storeThemeCategoryInterface = ((StoreThemeCategoryInterface)(Object)(categoryLoaderInterface.getAll(((CategoryInterface)(Object)(rootStoreThemeCategoryInterface)))));
            this.validationInterface = new StoreThemeCategoryPathValidationView(((StoreThemeCategoryInterface)(Object)(storeThemeCategoryInterface)));
            isValid = this.validationInterface.isValid();
            DomNodeInterface domNodeInterface = ((DomNodeInterface)(Object)(this.validationInterface));
            Document document = DomDocumentHelper.create();
            document.appendChild(domNodeInterface.toXmlNode(document));
            String documentString = XmlDocumentHelper.toString(document);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.putF(JR.cat("Setting Data: ", JR.str(documentString)), this, this.commonStrings.CONSTRUCTOR);
            }
            this.getTransformInfoInterface().setData(documentString);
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
            stringBuffer.append_(this.validationInterface.validationInfo());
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
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

