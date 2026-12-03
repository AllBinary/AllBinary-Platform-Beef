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

    public class CategoryView : DomNodeInterface
    {
        public LogUtil logUtil;
        public CategoryInterface categoryInterface;

        public void jfields_CategoryView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(CategoryInterface categoryInterface)
        {
            this.jfields_CategoryView();
        this.categoryInterface = categoryInterface;
        }
    

        public virtual CategoryInterface getCategoryInterface()
        {
        return this.categoryInterface;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = document.createElement(CategoryData.getInstance().NAME);
        BasicArrayList childCategoryVector = this.categoryInterface.getChildNodes();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY))
        {
            this.logUtil.putF(JR.cat("Number Of Children: ", JR.str(childCategoryVector.size())), this, "toXmlNode");
        }
        int32 size = childCategoryVector.size();
        for (int32 i = 0; i < size; i++)
        {
            Object anyType = childCategoryVector.get(i);
            CategoryPropertiesInterface categoryPropertiesInterface = null;
            if (InterfaceUtil.isImplemented("CategoryPropertiesInterface", anyType))
            {
                categoryPropertiesInterface = ((CategoryPropertiesInterface)(Object)(anyType));
            }
            else if (InterfaceUtil.isImplemented("CategoryInterface", anyType))
            {
                CategoryInterface categoryInterface = ((CategoryInterface)(Object)(anyType));
                categoryPropertiesInterface = categoryInterface.getProperties();
            }
            else
            {
                String isImpl = InterfaceUtil.viewAll(JR.getClass(anyType), CommonSeps.getInstance().NEW_LINE);
                { JR.Throw(new JException(JR.cat(JR.cat("CategoryView found unknown object.\n", "Show Testing:"), JR.str(isImpl)))); return default; }
            }
            Node childCategoryNode = new CategoryPropertiesView(categoryPropertiesInterface).toXmlNode(document);
            node.appendChild(childCategoryNode);
        }
        return node;
        }
    }
}

