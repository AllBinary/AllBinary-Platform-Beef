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

    public class CategoryLoader : CategoryModifierTree, CategoryLoaderInterface
    {
        public LogUtil logUtil;

        public void jfields_CategoryLoader()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(CategoryFactoryInterface categoryFactoryInterface) : base(categoryFactoryInterface)
        {
            this.jfields_CategoryLoader();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            this.logUtil.putF(this.commonStrings.START, this, "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)");
        }
        }
    

        public virtual Document getDoc(CategoryInterface categoryInterface)
        {
        {
            if (categoryInterface.getProperties().getPath(categoryInterface.getHierarchy()) != null)
            {
                if (categoryInterface.getHierarchy().getLevel() == 1)
                {
                    AbFile rootAbFile = AbFile.createAbFileFromAbPath(categoryInterface.getRootFilePath());
                    if (!(rootAbFile.isDirectory()))
                    {
                        rootAbFile.mkdirs();
                        if (!(rootAbFile.isDirectory()))
                        {
                            { JR.Throw(new JException("Could Not Create Directory")); return default; }
                        }
                        this.save(categoryInterface);
                    }
                }
                AbPath fileAbPath = categoryInterface.getFilePath();
                CryptFileReader cryptFileReader = new CryptFileReader(CategoryData.getInstance().UNCRYPTED_EXTENSION, CategoryData.getInstance().ENCRYPTED_EXTENSION);
                Document document = DomDocumentHelper.create(cryptFileReader.get(fileAbPath));
                return document;
            }
            else
            {
                { JR.Throw(new JException("Null Category")); return default; }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                {
                    categoryInterface.log();
                }
                if (JR.jcatching)
                {
                    JException e2 = (JException)(JR.jcaught);
                    this.logUtil.put("Could Not Log Category", this, "getDoc", e);
                }
                this.logUtil.put(this.commonStrings.FAILURE, this, "getDoc", e);
            }
            return null;
        }
        }
    

        public virtual CategoryInterface get(CategoryInterface categoryInterface)
        {
        {
            Document document = this.getDoc(categoryInterface);
            Node categoryNode = DomSearchHelper.getNode(CategoryData.getInstance().NAME, document.getChildNodes());
            return this.addProperties(categoryInterface, categoryNode.getChildNodes());
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
        }
    

        public virtual CategoryInterface get(Document document)
        {
        {
            Node categoryNode = DomSearchHelper.getNode(CategoryData.getInstance().NAME, document.getChildNodes());
            CategoryInterface loadedCategoryInterface = this.categoryFactoryInterface.getRootInstanceFromNode(categoryNode);
            return this.addProperties(loadedCategoryInterface, categoryNode.getChildNodes());
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
        }
    

        public virtual CategoryInterface getAll(CategoryInterface categoryInterface)
        {
        {
            Document document = this.getDoc(categoryInterface);
            return this.getAll(document);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
        }
    

        public CategoryInterface getAll(Document document)
        {
        {
            Node categoryNode = DomSearchHelper.getNode(CategoryData.getInstance().NAME, document.getChildNodes());
            CategoryInterface loadedCategoryInterface = this.categoryFactoryInterface.getRootInstanceFromNode(categoryNode);
            return this.addProperties(loadedCategoryInterface, categoryNode.getChildNodes());
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
        }
    

        public CategoryInterface getAll(CategoryInterface parentCategoryInterface, NodeList categoryNodeList)
        {
        {
            if (categoryNodeList != null)
            {
                for (int32 index = 0; index < categoryNodeList.getLength(); index++)
                {
                    Node categoryNode = categoryNodeList.item(index);
                    if ((categoryNode != null) && (categoryNode.getNodeName().compareTo(CategoryData.getInstance().NAME) == 0))
                    {
                        CategoryInterface categoryInterface = ((CategoryInterface)(Object)(this.categoryFactoryInterface.getInstance(parentCategoryInterface.getHierarchy().getRoot(), parentCategoryInterface, categoryNode)));
                        parentCategoryInterface.addChild(categoryInterface);
                    }
                }
            }
            return parentCategoryInterface;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
        }
    

        public CategoryInterface addProperties(CategoryInterface loadedCategoryInterface, NodeList categoryNodeList)
        {
        {
            if (categoryNodeList != null)
            {
                for (int32 index = 0; index < categoryNodeList.getLength(); index++)
                {
                    Node categoryNode = categoryNodeList.item(index);
                    if ((categoryNode != null) && (categoryNode.getNodeName().compareTo(CategoryData.getInstance().NAME) == 0))
                    {
                        CategoryPropertiesInterface categoryPropertiesInterface = ((CategoryPropertiesInterface)(Object)(new CategoryProperties(categoryNode)));
                        loadedCategoryInterface.addChildProperty(categoryPropertiesInterface);
                    }
                }
            }
            return loadedCategoryInterface;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.GET, e);
            }
            return null;
        }
        }
    }
}

