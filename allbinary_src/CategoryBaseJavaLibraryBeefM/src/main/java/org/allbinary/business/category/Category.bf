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

    public class Category : CategoryInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public CategoryHierarchyInterface categoryHierarchyInterface;
        public CategoryPropertiesInterface categoryPropertiesInterface;
        public BasicArrayList childCategoryVector;
        public BasicArrayList typeVector;
        public Object PROPERTIES;
        public Object CATEGORY;
        public const String NOT_ROOT = "This is not the root so it has no file path.";

        public void jfields_Category()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.childCategoryVector = new BasicArrayListD();
            this.typeVector = new BasicArrayListD();
            this.PROPERTIES = JR.boxInteger(1);
            this.CATEGORY = JR.boxInteger(0);
        }
    

        public this(CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface)
        {
            this.jfields_Category();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, "Category(CategoryPropertiesFactoryInterface)");
        }
        this.categoryPropertiesInterface = categoryPropertiesFactoryInterface.getInstance();
        this.categoryHierarchyInterface = ((CategoryHierarchyInterface)(Object)(new CategoryHierarchy(this, this)));
        this.log();
        }
    

        public this(CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface, int32 level)
        {
            this.jfields_Category();
        this.categoryPropertiesInterface = categoryPropertiesFactoryInterface.getInstance();
        this.categoryHierarchyInterface = ((CategoryHierarchyInterface)(Object)(new CategoryHierarchy(this, this, level)));
        this.log();
        }
    

        public this(CategoryInterface rootCategoryInterface, CategoryInterface parentCategoryInterface, CategoryPropertiesFactoryInterface categoryPropertiesFactoryInterface)
        {
            this.jfields_Category();
        this.categoryPropertiesInterface = ((CategoryPropertiesInterface)(Object)(categoryPropertiesFactoryInterface.getInstance()));
        this.categoryHierarchyInterface = ((CategoryHierarchyInterface)(Object)(new CategoryHierarchy(rootCategoryInterface, parentCategoryInterface)));
        this.log();
        }
    

        public virtual Object getKey()
        {
        return this.categoryPropertiesInterface.getKey();
        }
    

        public virtual AbPath getRootFilePath()
        {
        AbPath rootAbPath = new AbPath(Category.NOT_ROOT, StringUtil.getInstance().EMPTY_STRING);
        CategoryInterface categoryInterface = this.categoryHierarchyInterface.getRoot();
        if (categoryInterface.getProperties().isRoot())
        {
            RootCategoryPropertiesInterface rootCategoryPropertiesInterface = ((RootCategoryPropertiesInterface)(Object)(categoryInterface.getProperties()));
            rootAbPath = rootCategoryPropertiesInterface.getRootFilePath();
        }
        return rootAbPath;
        }
    

        public virtual AbPath getFilePath()
        {
        return new AbPath(JR.cat(JR.str(JR.toString(this.getRootFilePath())), JR.str(JR.toString(this.getProperties().getPath(this.getHierarchy())))), this.getProperties().getFileName());
        }
    

        public virtual AbPath getWebAppPath()
        {
        CategoryInterface categoryInterface = this.categoryHierarchyInterface.getRoot();
        return categoryInterface.getProperties().getWebAppPath();
        }
    

        public virtual AbPath getPath()
        {
        return this.categoryPropertiesInterface.getPath(this.categoryHierarchyInterface);
        }
    

        public virtual bool addChildProperty(CategoryPropertiesInterface categoryPropertiesInterface)
        {
        this.typeVector.add(this.PROPERTIES);
        return this.childCategoryVector.add(categoryPropertiesInterface);
        }
    

        public virtual bool addChild(CategoryInterface categoryInterface)
        {
        this.removeDuplicateChild(categoryInterface);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            this.logUtil.putF("adding", this, "addChild");
        }
        CategoryHierarchyInterface childCategoryHierarchyInterface = categoryInterface.getHierarchy();
        childCategoryHierarchyInterface.setParent(this);
        childCategoryHierarchyInterface.setRoot(this.getHierarchy().getRoot());
        categoryInterface.setHierarchy(childCategoryHierarchyInterface);
        this.typeVector.add(this.CATEGORY);
        return this.childCategoryVector.add(categoryInterface);
        }
    

        public virtual BasicArrayList getChildNodes()
        {
        return this.childCategoryVector;
        }
    

        public virtual bool removeChild(CategoryInterface categoryInterface)
        {
        BasicArrayList removalVector = new BasicArrayListD();
        bool bool_return = false;
        int32 size = this.childCategoryVector.size();
        for (int32 index = 0; index < size; index++)
        {
            if (JR.same(this.CATEGORY, this.typeVector.get(index)))
            {
                Object anyType = this.childCategoryVector.get(index);
                CategoryInterface currentCategoryInterface = ((CategoryInterface)(Object)(anyType));
                if (JString.compareTo(currentCategoryInterface.getProperties().getValue(), categoryInterface.getProperties().getValue()) == 0)
                {
                    removalVector.add(currentCategoryInterface);
                    bool_return = true;
                }
            }
        }
        this.removal(removalVector);
        return bool_return;
        }
    

        public void removal(BasicArrayList removalVector)
        {
        int32 removalSize = removalVector.size();
        for (int32 index = 0; index < removalSize; index++)
        {
            Object anyType = removalVector.get(index);
            int32 objectIndex = this.childCategoryVector.indexOf(anyType);
            this.typeVector.remove(objectIndex);
            this.childCategoryVector.remove(objectIndex);
        }
        }
    

        public bool removeDuplicateChild(CategoryInterface categoryInterface)
        {
        BasicArrayList removalVector = new BasicArrayListD();
        bool bool_return = false;
        int32 size = this.childCategoryVector.size();
        for (int32 index = 0; index < size; index++)
        {
            Object anyType = this.childCategoryVector.get(index);
            if (JR.same(this.PROPERTIES, this.typeVector.get(index)))
            {
                CategoryPropertiesInterface categoryPropertiesInterface = ((CategoryPropertiesInterface)(Object)(anyType));
                if (JString.compareTo(categoryInterface.getProperties().getValue(), categoryPropertiesInterface.getValue()) == 0)
                {
                    removalVector.add(categoryPropertiesInterface);
                    bool_return = true;
                    break;
                }
            }
            else if (JR.same(this.CATEGORY, this.typeVector.get(index)))
            {
                CategoryInterface existingCategoryInterface = ((CategoryInterface)(Object)(anyType));
                CategoryPropertiesInterface categoryPropertiesInterface = existingCategoryInterface.getProperties();
                if (JString.compareTo(categoryInterface.getProperties().getValue(), categoryPropertiesInterface.getValue()) == 0)
                {
                    removalVector.add(existingCategoryInterface);
                    bool_return = true;
                    break;
                }
            }
        }
        this.removal(removalVector);
        return bool_return;
        }
    

        public virtual bool isLeaf()
        {
        if (this.childCategoryVector == null)
        {
            { JR.Throw(new JException("Category Error")); return default; }
        }
        if (this.childCategoryVector.size() == 0)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual CategoryPropertiesInterface getProperties()
        {
        return this.categoryPropertiesInterface;
        }
    

        public virtual void setProperties(CategoryPropertiesInterface categoryPropertiesInterface)
        {
        this.categoryPropertiesInterface = categoryPropertiesInterface;
        }
    

        public virtual CategoryHierarchyInterface getHierarchy()
        {
        return this.categoryHierarchyInterface;
        }
    

        public virtual void setHierarchy(CategoryHierarchyInterface categoryHierarchyInterface)
        {
        this.categoryHierarchyInterface = categoryHierarchyInterface;
        }
    

        public virtual Object isValid()
        {
        if (!(this.categoryPropertiesInterface.isValid().booleanValue()))
        {
            return false;
        }
        int32 size = this.childCategoryVector.size();
        for (int32 index = 0; index < size; index++)
        {
            Object anyType = this.childCategoryVector.get(index);
            if (JR.same(this.PROPERTIES, this.typeVector.get(index)))
            {
                CategoryPropertiesInterface categoryPropertiesInterface = ((CategoryPropertiesInterface)(Object)(anyType));
                if (!(categoryPropertiesInterface.isValid().booleanValue()))
                {
                    return false;
                }
            }
            else if (JR.same(this.CATEGORY, this.typeVector.get(index)))
            {
                CategoryInterface categoryInterface = ((CategoryInterface)(Object)(anyType));
                if (!(categoryInterface.isValid().booleanValue()))
                {
                    return false;
                }
            }
        }
        return true;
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
    

        public virtual HashMap toHashMap()
        {
        HashMap categoryHashMap = this.categoryPropertiesInterface.toHashMap();
        return categoryHashMap;
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList categoryVector = this.categoryPropertiesInterface.toVector();
        categoryVector.add(this.childCategoryVector);
        return categoryVector;
        }
    

        public virtual void log()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Category Name: ");
            stringBuffer.append_(this.categoryPropertiesInterface.getValue());
            stringBuffer.append_("\nPath = ");
            stringBuffer.append_(JR.toString(this.getPath()));
            stringBuffer.append_("\nFile Path: ");
            stringBuffer.append_(JR.toString(this.getFilePath()));
            this.logUtil.putF(JR.toString(stringBuffer), this, "log()");
        }
        }
    }
}

