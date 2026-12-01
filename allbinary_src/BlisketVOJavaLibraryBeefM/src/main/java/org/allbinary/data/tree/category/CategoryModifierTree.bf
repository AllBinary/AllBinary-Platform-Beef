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

    public class CategoryModifierTree : CategoryPrivateTree, CategoryModifierTreeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public Directory directory;

        public void jfields_CategoryModifierTree()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.directory = Directory.getInstance();
        }
    

        public this(CategoryFactoryInterface categoryFactoryInterface) : base(categoryFactoryInterface)
        {
            this.jfields_CategoryModifierTree();
        
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            this.logUtil.putF(this.commonStrings.START, this, "CategoryModifierTree(CategoryFactoryInterface categoryFactoryInterface)");
        }
        }
    

        public virtual void insert(CategoryInterface parentCategoryInterface, CategoryInterface newChildCategoryInterface)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
            {
                this.logUtil.putF("Inserting", this, "insert()");
            }
            if (parentCategoryInterface.isValid().booleanValue())
            {
                parentCategoryInterface.addChild(newChildCategoryInterface);
                AbPath directoryToBeCreatedAbPath = new AbPath(JR.cat(JR.str(JR.toString(newChildCategoryInterface.getRootFilePath())), JR.str(JR.toString(newChildCategoryInterface.getPath()))), StringUtil.getInstance().EMPTY_STRING);
                this.directory.create(directoryToBeCreatedAbPath);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
                {
                    this.logUtil.putF("Saving", this, "insert()");
                }
                this.save(parentCategoryInterface);
                this.save(newChildCategoryInterface);
            }
            else
            {
                { JR.Throw(new JException("Will Not Add Null Category")); return; }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "insert", e);
            }
        }
        }
    

        public virtual void delete_(CategoryInterface parentCategoryInterface, CategoryInterface existingChildCategoryInterface)
        {
        {
            if (parentCategoryInterface.isValid().booleanValue())
            {
                parentCategoryInterface.addChild(existingChildCategoryInterface);
                AbPath directoryToBeDeletedAbPath = new AbPath(JR.cat(JR.str(JR.toString(existingChildCategoryInterface.getRootFilePath())), JR.str(JR.toString(existingChildCategoryInterface.getPath()))), StringUtil.getInstance().EMPTY_STRING);
                this.delete_(existingChildCategoryInterface);
                parentCategoryInterface.removeChild(existingChildCategoryInterface);
                this.save(parentCategoryInterface);
                this.directory.remove(directoryToBeDeletedAbPath);
            }
            else
            {
                { JR.Throw(new JException("Will Not Add Null Category")); return; }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, this.commonStrings.delete_, e);
            }
        }
        }
    }
}

