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

    public class ImageActionScriptOutput : BasicProfileActionScriptOutput, ImageActionScriptOutputInterface
    {
        public LogUtil logUtil;
        public bool saved;
        public bool display;
        public ImageTypes imageTypes;
        public ImageActionScriptOutputJPanel actionScriptOutputJPanel;
        public const String NAME = "Captures";

        public void jfields_ImageActionScriptOutput()
        {
            this.logUtil = LogUtil.getInstance();
            this.saved = false;
            this.display = false;
        }
    

        public this(Node node) : base(ImageActionScriptOutput.NAME, node)
        {
            this.jfields_ImageActionScriptOutput();
        
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        Node actionNode = DomSearchHelper.getNode(ImageActionScriptOutputData.NAME, node.getChildNodes());
        if (actionNode != null)
        {
            NodeList nodeList = actionNode.getChildNodes();
            for (int32 index = 0; index < nodeList.getLength(); index++)
            {
                Node childNode = nodeList.item(index);
                if (childNode.getNodeName().compareTo(ImageActionScriptOutputData.SAVE) == 0)
                {
                    String booleanString = DomNodeHelper.getTextNodeValue(childNode);
                    this.setSaved(JR.booleanValue(JR.boxBoolean(booleanString)));
                }
                else if (childNode.getNodeName().compareTo(ImageActionScriptOutputData.DISPLAY) == 0)
                {
                    String booleanString = DomNodeHelper.getTextNodeValue(childNode);
                    this.setSaved(JR.booleanValue(JR.boxBoolean(booleanString)));
                }
                else if (childNode.getNodeName().compareTo(ImageActionScriptOutputData.TYPES) == 0)
                {
                    this.setImageTypes(new ImageTypes(childNode));
                }
                else
                {
                    { JR.Throw(new JException("Action Script Output Unknown Node")); return; }
                }
            }
        }
        else
        {
            { JR.Throw(new JException("Action Script Output Node Null")); return; }
        }
        this.setAllowsChildren(false);
        this.actionScriptOutputJPanel = new ImageActionScriptOutputJPanel(this);
        }
    

        public this() : base(ImageActionScriptOutput.NAME)
        {
            this.jfields_ImageActionScriptOutput();
        
        this.setImageTypes(new ImageTypes());
        this.setAllowsChildren(false);
        this.actionScriptOutputJPanel = new ImageActionScriptOutputJPanel(this);
        }
    

        public virtual ImageActionScriptOutputJPanel getActionScriptOutputJPanel()
        {
        return this.actionScriptOutputJPanel;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(ImageActionScriptOutputData.DISPLAY, JBoolean.toString(this.isDisplay()));
        hashMap.put(ImageActionScriptOutputData.SAVE, JBoolean.toString(this.isSaved()));
        this.logUtil.putF(JR.cat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()");
        return hashMap;
        }
    

        public override Node toXmlNode(Document document)
        {
        Node node = base.toXmlNode(document);
        Node newNode = ModDomHelper.createNodeWithValueNodes(document, ImageActionScriptOutputData.NAME, this.toHashMap());
        newNode.appendChild(this.getImageTypes().toXmlNode(document));
        node.appendChild(newNode);
        return node;
        }
    

        public override void process(Object frame)
        {
        ImageActionScriptOutputProcessor.process(this, frame);
        }
    

        public override void showDialog()
        {
        this.actionScriptOutputJPanel.getCapturedImageActionJDialog().setVisible(true);
        }
    

        public virtual bool isSaved()
        {
        return this.saved;
        }
    

        public virtual void setSaved(bool saved)
        {
        this.saved = saved;
        }
    

        public virtual bool isDisplay()
        {
        return this.display;
        }
    

        public virtual void setDisplay(bool display)
        {
        this.display = display;
        }
    

        public virtual String future_toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(" Is Save: ");
        stringBuffer.appendboolean(this.isSaved());
        stringBuffer.append_(" Is Display: ");
        stringBuffer.appendboolean(this.isDisplay());
        stringBuffer.append_(" ");
        stringBuffer.append_(JR.toString(this.getImageTypes()));
        return JR.toString(stringBuffer);
        }
    

        public virtual void log()
        {
        this.logUtil.putF(this.future_toString(), this, "log");
        }
    

        public virtual ImageTypes getImageTypes()
        {
        return this.imageTypes;
        }
    

        public virtual void setImageTypes(ImageTypes imageTypes)
        {
        this.imageTypes = imageTypes;
        }
    }
}

