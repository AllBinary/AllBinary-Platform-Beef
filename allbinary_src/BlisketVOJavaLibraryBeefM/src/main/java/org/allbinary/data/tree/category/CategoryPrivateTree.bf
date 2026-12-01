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

    public class CategoryPrivateTree
    {
        public LogUtil logUtil;
        public CategoryFactoryInterface categoryFactoryInterface;

        public void jfields_CategoryPrivateTree()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(CategoryFactoryInterface categoryFactoryInterface)
        {
            this.jfields_CategoryPrivateTree();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.START, this, "CategoryPrivateTree(CategoryFactoryInterface categoryFactoryInterface)");
        }
        this.categoryFactoryInterface = categoryFactoryInterface;
        }
    

        public virtual void save(CategoryInterface categoryInterface)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
        {
            this.logUtil.putF(JR.cat("Saving Category File: ", JR.str(categoryInterface.getFilePath())), this, "save()");
        }
        Document document = new CategoryComponent(categoryInterface).toXmlDoc();
        CryptFileWriter cryptFileWriter = new CryptFileWriter(CategoryData.getInstance().UNCRYPTED_EXTENSION, CategoryData.getInstance().ENCRYPTED_EXTENSION);
        cryptFileWriter.write(categoryInterface.getFilePath(), document);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
        {
            this.logUtil.putF("end", this, "save()");
        }
        }
    

        public virtual void delete_(CategoryInterface categoryInterface)
        {
        if (categoryInterface.isLeaf())
        {
            AbFile categoryFile = AbFile.createAbFileFromAbPath(categoryInterface.getFilePath());
            if (categoryFile.delete_())
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
                {
                    this.logUtil.putF(JR.cat("Removed: ", JR.str(categoryInterface.getFilePath())), this, "delete(CategoryInterface)");
                }
            }
        }
        else
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.putF("Not a leaf unable to remove", this, "delete(CategoryInterface)");
            }
        }
        }
    }
}

