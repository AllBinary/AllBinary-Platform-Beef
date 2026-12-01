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

    public class RootCategoryPropertiesAbstract : RootCategoryPropertiesInterface
    {
        public String category;
        public String fileName;

        public void jfields_RootCategoryPropertiesAbstract()
        {
            this.category = CategoryData.getInstance().ROOTCATEGORY;
            this.fileName = JR.cat(JR.cat(JR.str(this.category), JR.str(AbPathData.getInstance().EXTENSION_SEP)), JR.str(CategoryData.getInstance().UNCRYPTED_EXTENSION));
        }
    

        public this()
        {
            this.jfields_RootCategoryPropertiesAbstract();
        }
    

        public virtual Object getKey()
        {
        return ((Object)(this.getValue()));
        }
    

        public virtual String getValue()
        {
        return this.category;
        }
    

        public virtual void setValue(String value)
        {
        { JR.Throw(new JException("No Value Allowed")); return; }
        }
    

        public virtual void setRootFilePath(AbPath value)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void setRootFilePath(String value)
        {
        { JR.Throw(new JException("No Value Allowed")); return; }
        }
    

        public virtual AbPath getRootFilePath()
        {
        { JR.Throw(new JException("No Value Allowed")); return default; }
        }
    

        public virtual bool isRealRoot()
        {
        { JR.Throw(new JException("No A Real Root")); return default; }
        }
    

        public virtual bool isRoot()
        {
        { JR.Throw(new JException("Root but not implemented")); return default; }
        }
    

        public virtual String getWebAppPath(CategoryHierarchyInterface categoryHierarchyInterface)
        {
        { JR.Throw(new JException("Not Root")); return default; }
        }
    

        public virtual AbPath getPath(CategoryHierarchyInterface categoryHierarchyInterface)
        {
        return AbPath.createAbPath();
        }
    

        public virtual String getFileName()
        {
        return this.fileName;
        }
    

        public virtual Object isValid()
        {
        return true;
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

