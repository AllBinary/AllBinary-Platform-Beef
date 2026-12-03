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

    public class RootStoreCategoryProperties : RootCategoryPropertiesInterface, CategoryPropertiesInterface
    {
        public LogUtil logUtil;
        public AbPathData pathData;
        public AbPath fileAbPath;
        public AbPath abPath;
        public String category;
        public bool isRealRoot;
        public AbPath webAppAbPath;
        public TransformInfoInterface transformInfoInterface;

        public void jfields_RootStoreCategoryProperties()
        {
            this.logUtil = LogUtil.getInstance();
            this.pathData = AbPathData.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface)
        {
            this.jfields_RootStoreCategoryProperties();
        this.transformInfoInterface = transformInfoInterface;
        this.abPath = AbPath.createAbPath();
        this.category = CategoryData.getInstance().ROOTCATEGORY;
        this.isRealRoot = true;
        this.initPath();
        this.log();
        }
    

        public this(TransformInfoInterface transformInfoInterface, AbPath categoryAbPath)
        {
            this.jfields_RootStoreCategoryProperties();
        this.transformInfoInterface = transformInfoInterface;
        this.abPath = categoryAbPath;
        this.category = this.pathData.getNameFromPath(JR.toString(categoryAbPath));
        if (StringValidationUtil.getInstance().isEmpty(this.category))
        {
            this.isRealRoot = true;
            this.category = CategoryData.getInstance().ROOTCATEGORY;
        }
        this.initPath();
        this.log();
        }
    

        public this(TransformInfoInterface transformInfoInterface, Node node)
        {
            this.jfields_RootStoreCategoryProperties();
        this.transformInfoInterface = transformInfoInterface;
        String categoryPath = CategoryUtil.getNameFromNode(node);
        this.abPath = new AbPath(categoryPath, StringUtil.getInstance().EMPTY_STRING);
        this.category = this.pathData.getNameFromPath(categoryPath);
        if (StringValidationUtil.getInstance().isEmpty(this.category))
        {
            this.isRealRoot = true;
            this.category = CategoryData.getInstance().ROOTCATEGORY;
        }
        this.initPath();
        this.log();
        }
    

        public this(TransformInfoInterface transformInfoInterface, HashMap categoryPropertiesHashMap)
        {
            this.jfields_RootStoreCategoryProperties();
        this.transformInfoInterface = transformInfoInterface;
        String categoryPath = JString.newString(((String)(Object)(categoryPropertiesHashMap.get(CategoryData.getInstance().NAME))));
        this.abPath = new AbPath(categoryPath, StringUtil.getInstance().EMPTY_STRING);
        this.category = this.pathData.getNameFromPath(categoryPath);
        if (StringValidationUtil.getInstance().isEmpty(this.category))
        {
            this.isRealRoot = true;
            this.category = CategoryData.getInstance().ROOTCATEGORY;
        }
        this.initPath();
        this.log();
        }
    

        public virtual void initPath()
        {
        TransformInfoHttpInterface transformInfoHttpStoreInterface = ((TransformInfoHttpInterface)(Object)(this.transformInfoInterface));
        StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(transformInfoHttpStoreInterface.getStoreName());
        String postPath = JR.cat(JR.str(storeFrontInterface.getCurrentHostNamePath()), JR.str(storeFrontInterface.getCategoryPath()));
        HttpServletRequest httpServletRequest = ((HttpServletRequest)(Object)(transformInfoHttpStoreInterface.getPageContext().getRequest()));
        this.webAppAbPath = new AbPath(JR.cat(JR.str(httpServletRequest.getContextPath()), JR.str(postPath)), StringUtil.getInstance().EMPTY_STRING);
        this.setRootFilePath(new AbPath(JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(postPath)), StringUtil.getInstance().EMPTY_STRING));
        }
    

        public virtual bool isRealRoot()
        {
        return this.isRealRoot;
        }
    

        public virtual bool isRoot()
        {
        return true;
        }
    

        public virtual Object getKey()
        {
        return ((Object)(this.getValue()));
        }
    

        public virtual void setPath(AbPath path)
        {
        this.abPath = path;
        }
    

        public virtual void setRootFilePath(AbPath value)
        {
        this.fileAbPath = value;
        }
    

        public virtual AbPath getRootFilePath()
        {
        return this.fileAbPath;
        }
    

        public virtual String getValue()
        {
        return this.category;
        }
    

        public virtual AbPath getWebAppPath()
        {
        return this.webAppAbPath;
        }
    

        public virtual AbPath getPath(CategoryHierarchyInterface categoryHierarchyInterface)
        {
        return this.abPath;
        }
    

        public virtual String getFileName()
        {
        return JR.cat(JR.cat(JR.str(this.getValue()), JR.str(AbPathData.getInstance().EXTENSION_SEP)), JR.str(CategoryData.getInstance().UNCRYPTED_EXTENSION));
        }
    

        public virtual void setValue(String value)
        {
        this.category = value;
        }
    

        public virtual Object isValid()
        {
        return true;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap categoryHashMap = StdUtil.getInstance().createHashMap();
        categoryHashMap.put(CategoryData.getInstance().NAME, this.getValue());
        return categoryHashMap;
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList categoryVector = new BasicArrayListD();
        categoryVector.add(this.getValue());
        return categoryVector;
        }
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public virtual String validationInfo()
        {
        return null;
        }
    

        public virtual void log()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_("filePath = ").append_(JR.toString(this.fileAbPath)).append_("\npath = ").append_(JR.toString(this.abPath)).append_("\ncategory = ").append_(this.category)), this, "log()");
        }
        }
    }
}

