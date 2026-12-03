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

    public class ImageTypes
    {
        public BasicArrayList vector;

        public void jfields_ImageTypes()
        {
            this.vector = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_ImageTypes();
        }
    

        public this(Node node)
        {
            this.jfields_ImageTypes();
        NodeList nodeList = node.getChildNodes();
        for (int32 index = 0; index < nodeList.getLength(); index++)
        {
            Node childNode = nodeList.item(index);
            if (childNode.getNodeName().compareTo(ImageActionScriptOutputData.TYPE) == 0)
            {
                String nextImageTypeString = DomNodeHelper.getTextNodeValue(childNode);
                this.getVector().add(InputImageType.getInstance(nextImageTypeString));
            }
            else
            {
                { JR.Throw(new JException("ImageTypes Unknown Node")); return; }
            }
        }
        }
    

        public static ImageTypes valueOf(Object[] anyType)
        {
        ImageTypes imageTypes = new ImageTypes();
        for (int32 index = 0; index < ((int32)anyType.Count); index++)
        {
            InputImageType imageType = InputImageType.getInstance(((String)(Object)(anyType[index])));
            imageTypes.getVector().add(imageType);
        }
        return imageTypes;
        }
    

        public virtual BasicArrayList getVector()
        {
        return this.vector;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node newNode = document.createElement(ImageActionScriptOutputData.TYPES);
        int32 size = this.vector.size();
        for (int32 index = 0; index < size; index++)
        {
            InputImageType imageType = ((InputImageType)(Object)(this.vector.get(index)));
            newNode.appendChild(ModDomHelper.createTextNode(document, ImageActionScriptOutputData.TYPE, imageType.getName()));
        }
        return newNode;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("ImageTypes: ");
        int32 size = this.vector.size();
        for (int32 index = 0; index < size; index++)
        {
            InputImageType imageType = ((InputImageType)(Object)(this.vector.get(index)));
            stringBuffer.append_(imageType.getName());
            if (index < (size - 1))
            {
                stringBuffer.append_(", ");
            }
        }
        return JR.toString(stringBuffer);
        }
    }
}

