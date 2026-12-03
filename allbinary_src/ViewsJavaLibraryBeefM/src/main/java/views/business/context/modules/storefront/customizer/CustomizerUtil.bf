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

    public class CustomizerUtil
    {
        public LogUtil logUtil;
        public static CustomizerUtil instance;

        static this()
        {
            CustomizerUtil.instance = new CustomizerUtil();
        }

        public void jfields_CustomizerUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static CustomizerUtil getInstance()
        {
        return CustomizerUtil.instance;
        }
    

        public this()
        {
            this.jfields_CustomizerUtil();
        }
    

        public virtual TransformInfoInterface getTransformInfoInterfaceToCustomize(TransformInfoInterface customizerTransformInfoInterface, TransformInfoInterface transformInfoInterface)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(customizerTransformInfoInterface.getName())), this, "getTransformInfoInterfaceToCustomize()");
        }
        TransformInfoEntity transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance();
        String viewName = transformInfoInterface.getName();
        TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(customizerTransformInfoInterface));
        TransformInfoInterface customizedTransformInfoInterface = transformInfoEntityInterface.get(viewName, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext());
        return customizedTransformInfoInterface;
        }
    

        public virtual BasicArrayList getTransformInfoObjectConfigComponentNodesToCustomize(TransformInfoInterface customizerTransformInfoInterface, TransformInfoInterface transformInfoInterface)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(customizerTransformInfoInterface.getName())), this, "getTransformInfoObjectConfigComponentNodesToCustomize()");
        }
        TransformInfoEntity transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance();
        String viewName = transformInfoInterface.getName();
        TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(customizerTransformInfoInterface));
        TransformInfoInterface customizedTransformInfoInterface = transformInfoEntityInterface.get(viewName, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext());
        return this.getTransformInfoObjectConfigComponentNodes(customizedTransformInfoInterface);
        }
    

        public virtual BasicArrayList getTransformInfoObjectConfigComponentNodes(TransformInfoInterface transformInfoInterface)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(transformInfoInterface.getName())), this, "getTransformInfoObjectConfigComponentNodes()");
        }
        TransformInfoObjectConfigInterface transformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface();
        return transformInfoObjectConfigInterface.getTransforms();
        }
    

        public virtual BasicArrayList getTransformInfoObjectConfigGroupComponentNodes(TransformInfoInterface transformInfoInterface)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(transformInfoInterface.getName())), this, "getTransformInfoObjectConfigComponentNodes()");
        }
        TransformInfoObjectConfigInterface transformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface();
        return transformInfoObjectConfigInterface.getGroupTransforms();
        }
    

        public virtual void insert(TransformInfoInterface transformInfoInterface, DomNodeInterface domNodeInterface)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(transformInfoInterface.getName())), this, "insert()");
        }
        TransformInfoEntity transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance();
        BasicArrayList allViewsToBeModified = this.getTransformInfoObjectConfigGroupComponentNodes(transformInfoInterface);
        Document document = DomDocumentHelper.create();
        document.appendChild(domNodeInterface.toXmlNode(document));
        String documentString = XmlDocumentHelper.toString(document);
        StringMaker stringBuffer = new StringMaker();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            stringBuffer.append_("Total Views For Modification: ");
            stringBuffer.appendint(allViewsToBeModified.size());
            stringBuffer.append_(" New Xml/Data: ");
            stringBuffer.append_(documentString);
            this.logUtil.putF(JR.toString(stringBuffer), this, "insert()");
        }
        transformInfoInterface.setData(documentString);
        int32 size = allViewsToBeModified.size();
        for (int32 index = 0; index < size; index++)
        {
            TransformInfo transformInfo = ((TransformInfo)(Object)(allViewsToBeModified.get(index)));
            String viewNameOfViewToBeModified = transformInfo.getName();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(transformInfoInterface.getName());
                stringBuffer.append_(" is modifying view: ");
                stringBuffer.append_(viewNameOfViewToBeModified);
                this.logUtil.putF(JR.toString(stringBuffer), this, "insert()");
            }
            TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(transformInfoInterface));
            TransformInfoInterface specifiedTransformInfoInterface = transformInfoEntityInterface.get(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext());
            if (specifiedTransformInfoInterface == null)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append_(transformInfoInterface.getName());
                    stringBuffer.append_(" is unable to add data to view: ");
                    stringBuffer.append_(viewNameOfViewToBeModified);
                    stringBuffer.append_(" since it does not exist");
                    this.logUtil.putF(JR.toString(stringBuffer), this, "insert()");
                }
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF(JR.cat(JR.cat(JR.str(transformInfoInterface.getName()), " is adding data to view: "), JR.str(viewNameOfViewToBeModified)), this, "insert()");
                }
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    stringBuffer.delete_(0, stringBuffer.length());
                    stringBuffer.append_(viewNameOfViewToBeModified);
                    stringBuffer.append_(" is changing data in ");
                    stringBuffer.append_(JR.toString(specifiedTransformInfoInterface.getDataFilePath()));
                    stringBuffer.append_(" to the following data:\n");
                    stringBuffer.append_(documentString);
                    this.logUtil.putF(JR.toString(stringBuffer), this, "insert()");
                }
                this.write(specifiedTransformInfoInterface, documentString);
            }
        }
        }
    

        public virtual void write(TransformInfoInterface specifiedTransformInfoInterface, String documentString)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(specifiedTransformInfoInterface.getName())), this, "write()");
        }
        TransformInfoEntity transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance();
        specifiedTransformInfoInterface.setData(documentString);
        transformInfoEntityInterface.update(specifiedTransformInfoInterface.toHashMap());
        }
    

        public virtual Document getViewDataForComponentsInObjectConfig(TransformInfoInterface transformInfoInterface)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("View Name: ", JR.str(transformInfoInterface.getName())), this, "getViewDataForComponentsInObjectConfig()");
        }
        TransformInfoObjectConfigInterface transformInfoObjectConfigInterface = transformInfoInterface.getObjectConfigInterface();
        BasicArrayList allViewsToBeModified = transformInfoObjectConfigInterface.getGroupTransforms();
        TransformInfoEntity transformInfoEntityInterface = TransformInfoEntityBuilder.getInstance();
        int32 size = allViewsToBeModified.size();
        for (int32 index = 0; index < size; index++)
        {
            TransformInfo nextTransformInfoInterface = ((TransformInfo)(Object)(allViewsToBeModified.get(index)));
            String viewNameOfViewToBeModified = nextTransformInfoInterface.getName();
            TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(transformInfoInterface));
            TransformInfoInterface specifiedTransformInfoInterface = transformInfoEntityInterface.get(viewNameOfViewToBeModified, httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext());
            return specifiedTransformInfoInterface.getDataDocument();
        }
        { JR.Throw(new JException("No Components Specified in ObjectConfig")); return default; }
        }
    }
}

