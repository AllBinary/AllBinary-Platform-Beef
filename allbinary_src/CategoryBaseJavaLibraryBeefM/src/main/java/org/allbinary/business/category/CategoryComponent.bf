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

    public class CategoryComponent : CategoryView, TransformInterface
    {
        public int32 NO_TYPE;

        public void jfields_CategoryComponent()
        {
            this.NO_TYPE = 0;
        }
    

        public this(CategoryInterface categoryInterface) : base(categoryInterface)
        {
            this.jfields_CategoryComponent();
        
        }
    

        public virtual int32 getTypeId()
        {
        return this.NO_TYPE;
        }
    

        public virtual TransformDocumentInterface getTransformDocumentInterface()
        {
        return null;
        }
    

        public virtual TransformInfoInterface getTransformInfoInterface()
        {
        return null;
        }
    

        public virtual void setTransformDocumentInterface(TransformDocumentInterface viewDocumentInterface)
        {
        }
    

        public virtual Document toXmlDoc()
        {
        Document document = DomDocumentHelper.create();
        document.appendChild(new CategoryView(this.getCategoryInterface()).toXmlNode(document));
        return document;
        }
    

        public virtual String view()
        {
        return null;
        }
    }
}

