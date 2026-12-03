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

    public class CategoryRequestHelper : ModifyTable
    {
        public LogUtil logUtil;
        public PageContext pageContext;
        public HashMap hashMap;
        public HttpServletRequest request;
        public CategoryLoaderInterface categoryLoaderInterface;
        public CategoryInterface categoryInterface;
        public CategoryInterface childCategoryInterface;
        public TransformInfoInterface transformInfoInterface;
        public static String categoryRequest;

        static this()
        {
            CategoryRequestHelper.categoryRequest = JR.toString(new StringMaker().append_("<").append_(CategoryData.getInstance().REQUEST).append_(">"));
        }

        public void jfields_CategoryRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_CategoryRequestHelper();
        {
            this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
            this.pageContext = pageContext;
            this.hashMap = hashMap;
            this.getXmlData();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "CategoryRequestHelper()", e);
            }
        }
        }
    

        public virtual void getXmlData()
        {
        {
            Map map = this.request.getParameterMap();
            CategoryData categoryData = CategoryData.getInstance();
            Set keys = map.keySet();
            Object[] keyArray = keys.toArray();
            int32 size = ((int32)keyArray.Count);
            if (size > 0)
            {
                String xmlRequest = ((String)(Object)(keyArray[0]));
                int32 index = 1;
                while ((index < size) && (!(JString.startsWith(xmlRequest, CategoryRequestHelper.categoryRequest))))
                {
                    xmlRequest = ((String)(Object)(keyArray[index]));
                    if (JString.startsWith(xmlRequest, CategoryRequestHelper.categoryRequest))
                    {
                        break;
                    }
                }
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
                {
                    this.logUtil.putF(xmlRequest, this, "getXmlData()");
                }
                Document document = DomDocumentHelper.create(xmlRequest);
                Node requestNode = DomSearchHelper.getNode(categoryData.REQUEST, document.getChildNodes());
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
                {
                    this.logUtil.putF(XmlDocumentHelper.toString(document), this, "getXmlData()");
                }
                this.setCategoryLoader(requestNode);
                Node parentCategoryNode = DomSearchHelper.getNode(categoryData.PARENT, requestNode.getChildNodes());
                Node categoryNode = DomSearchHelper.getNode(categoryData.NAME, parentCategoryNode.getChildNodes());
                this.categoryInterface = ((CategoryInterface)(Object)(new StoreCategoryFactory(this.transformInfoInterface).getRootInstanceFromNode(categoryNode)));
                this.categoryInterface = this.categoryLoaderInterface.get(this.categoryInterface);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
                {
                    this.categoryInterface.log();
                    this.logUtil.putF("Loaded Parent Category", this, "getXmlData()");
                }
                Node childCategoryNode = DomSearchHelper.getNodeNoThrow(categoryData.NAME, requestNode.getChildNodes());
                if (childCategoryNode != null)
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
                    {
                        this.logUtil.putF("Loading Child Category", this, "getXmlData()");
                    }
                    this.childCategoryInterface = ((CategoryInterface)(Object)(new StoreCategoryFactory(this.transformInfoInterface).getInstance(childCategoryNode)));
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
                    {
                        this.childCategoryInterface.log();
                        this.logUtil.putF("Loaded Child Category", this, "getXmlData()");
                    }
                }
                else
                {
                    this.childCategoryInterface = this.categoryInterface;
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getXmlData()", e);
            }
        }
        }
    

        public void setCategoryLoader(Node requestNode)
        {
        Node storeNameNode = DomSearchHelper.getNode(StoreFrontData.getInstance().NAME, requestNode.getChildNodes());
        if (storeNameNode != null)
        {
            String storeName = DomNodeHelper.getTextNodeValue(storeNameNode);
            if (storeName != null)
            {
                StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(storeName);
                this.transformInfoInterface = ((TransformInfoInterface)(Object)(new TransformInfoBasic(storeFrontInterface, this.hashMap, this.pageContext)));
                if (this.transformInfoInterface == null)
                {
                    { JR.Throw(new JException("TransformInfo null")); return; }
                }
                StoreCategoryFactory storeCategoryFactory = new StoreCategoryFactory(this.transformInfoInterface);
                this.categoryLoaderInterface = CategoryLoaderFactory.getInstance(storeCategoryFactory);
            }
            else
            {
                { JR.Throw(new JException(JR.cat("Store Name Error: ", JR.str(storeName)))); return; }
            }
        }
        }
    

        public override String insert()
        {
        {
            String success = "Successfully Added the following to the Category table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF("inserting", this, "insert()");
            }
            this.categoryLoaderInterface.insert(this.categoryInterface, this.childCategoryInterface);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "insert()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to add item to Category";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "insert()", e);
            }
            return error;
        }
        }
    

        public override String delete_()
        {
        {
            String success = JR.cat(JR.cat(JR.cat("Successfully Removed ", JR.str(CategoryData.getInstance().NAME)), "="), JR.str(this.childCategoryInterface.getPath()));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF("Deleting", this, "delete()");
            }
            this.categoryLoaderInterface.delete_(this.categoryInterface, this.childCategoryInterface);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "delete()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            {
                String error = JR.cat("Failed to remove category: ", JR.str(this.childCategoryInterface.getPath()));
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
                {
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e);
                }
                return error;
            }
            if (JR.jcatching)
            {
                JException e2 = (JException)(JR.jcaught);
                String error = "Failed to remove category and show the path of the failed category";
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
                {
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e2);
                }
                return error;
            }
        }
        }
    

        public virtual String viewCategory()
        {
        {
            Document document = new CategoryComponent(this.childCategoryInterface).toXmlDoc();
            String xmlString = XmlDocumentHelper.toString(document);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(xmlString, this, "viewCategory()");
            }
            return xmlString;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to get Category";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "viewCategory()", e);
            }
            return error;
        }
        }
    

        public virtual String viewCategories()
        {
        {
            String success = StringUtil.getInstance().EMPTY_STRING;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "viewCategories()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to view Categories table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "viewCategories()", e);
            }
            return error;
        }
        }
    

        public override String update()
        {
        {
            String success = "New Item Successfully added";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "update()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to add Item";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
        }
    }
}

