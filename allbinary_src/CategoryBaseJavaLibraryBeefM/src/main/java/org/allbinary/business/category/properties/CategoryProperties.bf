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

    public class CategoryProperties : CategoryPropertiesInterface
    {
        public LogUtil logUtil;
        public String category;
        public const int32 MAXDEPTH = 100;

        public void jfields_CategoryProperties()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String name)
        {
            this.jfields_CategoryProperties();
        this.category = name;
        }
    

        public this(Node node)
        {
            this.jfields_CategoryProperties();
        this.category = CategoryUtil.getNameFromNode(node);
        }
    

        public this(HashMap categoryPropertiesHashMap)
        {
            this.jfields_CategoryProperties();
        this.category = JString.newString(((String)(Object)(categoryPropertiesHashMap.get(CategoryData.getInstance().NAME))));
        }
    

        public virtual bool isRealRoot()
        {
        return false;
        }
    

        public virtual bool isRoot()
        {
        return false;
        }
    

        public virtual Object getKey()
        {
        return ((Object)(this.getValue()));
        }
    

        public virtual String getValue()
        {
        return this.category;
        }
    

        public virtual AbPath getPath(CategoryHierarchyInterface categoryHierarchyInterface)
        {
        AbPathData abPathData = AbPathData.getInstance();
        StringMaker pathStringBuffer = new StringMaker();
        BasicArrayList list = new BasicArrayListD();
        CategoryInterface nextParentCategoryInterface = categoryHierarchyInterface.getParent();
        if (!JR.same(this, nextParentCategoryInterface.getProperties()))
        {
            int32 depthIndex = 0;
            while (nextParentCategoryInterface != null)
            {
                if (nextParentCategoryInterface.getProperties().isRealRoot())
                {
                    break;
                }
                if (nextParentCategoryInterface.getProperties().isRoot())
                {
                    list.addAt(0, JR.toString(nextParentCategoryInterface.getPath()));
                }
                else
                {
                    pathStringBuffer.delete_(0, pathStringBuffer.length());
                    list.addAt(0, JR.toString(pathStringBuffer.append_(abPathData.SEPARATOR).append_(nextParentCategoryInterface.getProperties().getValue())));
                }
                if (JR.same(nextParentCategoryInterface, nextParentCategoryInterface.getHierarchy().getParent()))
                {
                    break;
                }
                nextParentCategoryInterface = nextParentCategoryInterface.getHierarchy().getParent();
                depthIndex++;
                if (depthIndex > CategoryProperties.MAXDEPTH)
                {
                    { JR.Throw(new JException("Probably Major Error")); return default; }
                }
            }
        }
        pathStringBuffer.delete_(0, pathStringBuffer.length());
        pathStringBuffer.append_(abPathData.SEPARATOR).append_(this.getValue());
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            pathStringBuffer.append_(((String)(Object)(list.get(index))));
        }
        pathStringBuffer.append_(abPathData.SEPARATOR);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            this.logUtil.putF(JR.cat("path = ", JR.str(JR.toString(pathStringBuffer))), this, "getPath");
        }
        return new AbPath(JR.toString(pathStringBuffer), StringUtil.getInstance().EMPTY_STRING);
        }
    

        public virtual String getFileName()
        {
        return JR.cat(JR.cat(JR.str(this.getValue()), JR.str(AbPathData.getInstance().EXTENSION_SEP)), JR.str(CategoryData.getInstance().UNCRYPTED_EXTENSION));
        }
    

        public virtual AbPath getWebAppPath()
        {
        { JR.Throw(new JException("Not Root")); return default; }
        }
    

        public virtual void setValue(String value)
        {
        this.category = value;
        }
    

        public virtual Object isValid()
        {
        Object returnBoolean = false;
        if (StringValidationUtil.getInstance().isValidRequired(this.category, 1, AbSqlData.MAXSTRING))
        {
            returnBoolean = true;
        }
        return returnBoolean;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap categoryHashMap = StdUtil.getInstance().createHashMap();
        categoryHashMap.put(CategoryData.getInstance().NAME, this.category);
        return categoryHashMap;
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList categoryVector = new BasicArrayListD();
        categoryVector.add(this.category);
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
    }
}

