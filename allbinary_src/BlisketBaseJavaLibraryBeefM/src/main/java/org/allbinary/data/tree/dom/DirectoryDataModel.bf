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

    public class DirectoryDataModel : DomNodeInterface, TransformInterface
    {
        public BasicArrayList fileBasicArrayList;
        public TransformDocumentInterface transformDocumentInterface;
        public int32 NO_TYPE;

        public void jfields_DirectoryDataModel()
        {
            this.NO_TYPE = 0;
        }
    

        public this(AbFile file)
        {
            this.jfields_DirectoryDataModel();
        this.fileBasicArrayList = Directory.getInstance().search(file);
        this.transformDocumentInterface = ((TransformDocumentInterface)(Object)(TransformDocumentFactory.getInstance()));
        }
    

        public virtual int32 getTypeId()
        {
        return this.NO_TYPE;
        }
    

        public virtual TransformInfoInterface getTransformInfoInterface()
        {
        return null;
        }
    

        public virtual void setTransformDocumentInterface(TransformDocumentInterface transformDocumentInterface)
        {
        this.transformDocumentInterface = transformDocumentInterface;
        }
    

        public virtual TransformDocumentInterface getTransformDocumentInterface()
        {
        return this.transformDocumentInterface;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node dirNode = document.createElement("dir");
        int32 size = this.fileBasicArrayList.size();
        AbFile nextFile = null;
        Node fileNode = null;
        for (int32 index = 0; index < size; index++)
        {
            nextFile = ((AbFile)(Object)(this.fileBasicArrayList.get(index)));
            fileNode = new FileDomDataModel(nextFile).toXmlNode(document);
            dirNode.appendChild(fileNode);
        }
        return dirNode;
        }
    

        public virtual Document toXmlDoc()
        {
        return this.getTransformDocumentInterface().getDoc();
        }
    

        public virtual String view()
        {
        Node node = this.toXmlNode(this.getTransformDocumentInterface().getDoc());
        this.getTransformDocumentInterface().getBaseNode().appendChild(node);
        return XmlDocumentHelper.toString(this.getTransformDocumentInterface().getDoc());
        }
    }
}

