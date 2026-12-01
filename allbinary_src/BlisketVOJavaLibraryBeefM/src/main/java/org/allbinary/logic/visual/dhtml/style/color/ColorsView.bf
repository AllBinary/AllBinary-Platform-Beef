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

    public class ColorsView : DomNodeInterface
    {
        public CommonPhoneStrings commonPhoneStrings;
        public int32 HEXRADIX;
        public int32 MAX;
        public int32 delta;

        public void jfields_ColorsView()
        {
            this.commonPhoneStrings = CommonPhoneStrings.getInstance();
            this.HEXRADIX = 16;
            this.MAX = 255;
            this.delta = 20;
        }
    

        public this()
        {
            this.jfields_ColorsView();
        }
    

        public virtual Node getColorNode(Document document, int32 redIndex, int32 greenIndex, int32 blueIndex)
        {
        StringMaker hexColorStringBuffer = new StringMaker();
        if (redIndex < this.HEXRADIX)
        {
            hexColorStringBuffer.append_(this.commonPhoneStrings.ZERO);
        }
        hexColorStringBuffer.append_(JInteger.toString(redIndex, this.HEXRADIX));
        if (greenIndex < this.HEXRADIX)
        {
            hexColorStringBuffer.append_(this.commonPhoneStrings.ZERO);
        }
        hexColorStringBuffer.append_(JInteger.toString(greenIndex, this.HEXRADIX));
        if (blueIndex < this.HEXRADIX)
        {
            hexColorStringBuffer.append_(this.commonPhoneStrings.ZERO);
        }
        hexColorStringBuffer.append_(JInteger.toString(blueIndex, this.HEXRADIX));
        Node colorNode = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, JR.toString(hexColorStringBuffer));
        return colorNode;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = ModDomHelper.createNameValueNodes(document, ColorsData.getInstance().NAME, "RGB Colors In Hex");
        Node blackNode = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, "000000");
        node.appendChild(blackNode);
        for (int32 index = 0; index < this.MAX; index += this.delta)
        {
            StringMaker hexColorStringBuffer = new StringMaker();
            if (index < this.HEXRADIX)
            {
                hexColorStringBuffer.append_(this.commonPhoneStrings.ZERO);
            }
            hexColorStringBuffer.append_(JInteger.toString(index, this.HEXRADIX));
            if (index < this.HEXRADIX)
            {
                hexColorStringBuffer.append_(this.commonPhoneStrings.ZERO);
            }
            hexColorStringBuffer.append_(JInteger.toString(index, this.HEXRADIX));
            if (index < this.HEXRADIX)
            {
                hexColorStringBuffer.append_(this.commonPhoneStrings.ZERO);
            }
            hexColorStringBuffer.append_(JInteger.toString(index, this.HEXRADIX));
            Node colorNode = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, JR.toString(hexColorStringBuffer));
            node.appendChild(colorNode);
        }
        Node whiteNode = ModDomHelper.createNameValueNodes(document, ColorData.getInstance().NAME, "FFFFFF");
        node.appendChild(whiteNode);
        for (int32 blueIndex = this.MAX / 2; blueIndex < this.MAX; blueIndex += this.delta)
        {
            for (int32 greenIndex = 0; greenIndex < (this.MAX / 2); greenIndex += this.delta)
            {
                for (int32 redIndex = 0; redIndex < (this.MAX / 2); redIndex += this.delta)
                {
                    node.appendChild(this.getColorNode(document, redIndex, greenIndex, blueIndex));
                }
            }
        }
        for (int32 redIndex = this.MAX / 2; redIndex < this.MAX; redIndex += this.delta)
        {
            for (int32 greenIndex = 0; greenIndex < (this.MAX / 2); greenIndex += this.delta)
            {
                for (int32 blueIndex = 0; blueIndex < (this.MAX / 2); blueIndex += this.delta)
                {
                    node.appendChild(this.getColorNode(document, redIndex, greenIndex, blueIndex));
                }
            }
        }
        for (int32 greenIndex = this.MAX / 2; greenIndex < this.MAX; greenIndex += this.delta)
        {
            for (int32 redIndex = 0; redIndex < (this.MAX / 2); redIndex += this.delta)
            {
                for (int32 blueIndex = 0; blueIndex < (this.MAX / 2); blueIndex += this.delta)
                {
                    node.appendChild(this.getColorNode(document, redIndex, greenIndex, blueIndex));
                }
            }
        }
        for (int32 greenIndex = 0; greenIndex < this.MAX; greenIndex += (2 * this.delta))
        {
            for (int32 redIndex = 0; redIndex < this.MAX; redIndex += (2 * this.delta))
            {
                for (int32 blueIndex = 0; blueIndex < this.MAX; blueIndex += (2 * this.delta))
                {
                    node.appendChild(this.getColorNode(document, redIndex, greenIndex, blueIndex));
                }
            }
        }
        return node;
        }
    }
}

