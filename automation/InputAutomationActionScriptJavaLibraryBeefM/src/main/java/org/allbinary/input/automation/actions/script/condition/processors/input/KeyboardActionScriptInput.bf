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

    public class KeyboardActionScriptInput : BasicProfileActionScriptInput, KeyboardActionScriptInputInterface
    {
        public LogUtil logUtil;
        public Object[] keyArray;
        public KeyboardActionScriptInputJPanel keyboardActionScriptInputJPanel;
        public bool press;
        public bool release;
        public int32 delayBetweenKeys;
        public const String NAME = "Keyboard";

        public void jfields_KeyboardActionScriptInput()
        {
            this.logUtil = LogUtil.getInstance();
            this.keyArray = new Object[] (KeySingletonFactory.getInstance(KeyEvent.VK_0));
        }
    

        public this(Node node) : base(KeyboardActionScriptInput.NAME, node)
        {
            this.jfields_KeyboardActionScriptInput();
        
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        Node actionNode = DomSearchHelper.getNode(KeyboardActionScriptInputData.NAME, node.getChildNodes());
        if (actionNode != null)
        {
            NodeList nodeList = actionNode.getChildNodes();
            BasicArrayList vector = new BasicArrayListD();
            for (int32 index = 0; index < nodeList.getLength(); index++)
            {
                Node childNode = nodeList.item(index);
                if (childNode.getNodeName().startsWith(KeyboardActionScriptInputData.KEY))
                {
                    String keyString = DomNodeHelper.getTextNodeValue(childNode);
                    vector.add(JInteger.valueOf(keyString));
                }
                else if (childNode.getNodeName().compareTo(KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS) == 0)
                {
                    String time = DomNodeHelper.getTextNodeValue(childNode);
                    this.setDelayBetweenKeys(JInteger.valueOf(time).intValue());
                }
                else if (childNode.getNodeName().compareTo(KeyboardActionScriptInputData.PRESS) == 0)
                {
                    String value = DomNodeHelper.getTextNodeValue(childNode);
                    this.setPress(JBoolean.valueOf(value));
                }
                else if (childNode.getNodeName().compareTo(KeyboardActionScriptInputData.RELEASE) == 0)
                {
                    String value = DomNodeHelper.getTextNodeValue(childNode);
                    this.setRelease(JBoolean.valueOf(value));
                }
                else
                {
                    { JR.Throw(new JException("Action Script Input Unknown Node")); return; }
                }
            }
            this.setKeyArray(((Object[])(Object)(vector.toArrayType(new Object[vector.size()]))));
        }
        else
        {
            { JR.Throw(new JException("Action Script Input Node Null")); return; }
        }
        this.setAllowsChildren(false);
        if ((!(this.isPress())) && (!(this.isRelease())))
        {
            this.setNormal();
        }
        this.keyboardActionScriptInputJPanel = new KeyboardActionScriptInputJPanel(this);
        }
    

        public this() : base(KeyboardActionScriptInput.NAME)
        {
            this.jfields_KeyboardActionScriptInput();
        
        if ((!(this.isPress())) && (!(this.isRelease())))
        {
            this.setNormal();
        }
        this.setAllowsChildren(false);
        this.setTime(120);
        this.keyboardActionScriptInputJPanel = new KeyboardActionScriptInputJPanel(this);
        }
    

        public virtual int32 getDelayBetweenKeys()
        {
        return this.delayBetweenKeys;
        }
    

        public virtual void setDelayBetweenKeys(int32 delayBetweenKeys)
        {
        this.delayBetweenKeys = delayBetweenKeys;
        }
    

        public virtual bool isPress()
        {
        return this.press;
        }
    

        public virtual void setPress(bool press)
        {
        this.press = press;
        }
    

        public virtual bool isRelease()
        {
        return this.release;
        }
    

        public virtual void setRelease(bool release)
        {
        this.release = release;
        }
    

        public virtual bool isNormal()
        {
        return this.isRelease() && this.isPress();
        }
    

        public virtual void setNormal()
        {
        this.setPress(true);
        this.setRelease(true);
        }
    

        public virtual Object[] getKeyArray()
        {
        return this.keyArray;
        }
    

        public virtual void setKeyArray(Object[] keyArray)
        {
        if (keyArray != null)
        {
            this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().START), JR.str(((int32)keyArray.Count))), this, "setKeyArray");
        }
        this.keyArray = keyArray;
        }
    

        public override void showDialog()
        {
        this.keyboardActionScriptInputJPanel.getKeyActionJDialog().setVisible(true);
        }
    

        public virtual String getText()
        {
        return this.getText(this.getKeyArray());
        }
    

        public virtual void setText(String text)
        {
        this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().START), JR.str(text)), this, "setText");
        Object[] integerArray = this.integerArrayValue(text);
        this.setKeyArray(integerArray);
        }
    

        public static String getText(Object[] integerArray)
        {
        int32 index = 0;
        StringMaker stringBuffer = new StringMaker();
        while (index < ((int32)integerArray.Count))
        {
            Object nextInteger = integerArray[index];
            if (KeyUtil.isNormallyDisplayed(nextInteger))
            {
                stringBuffer.append_(KeyEvent.getKeyText(nextInteger));
            }
            else
            {
                stringBuffer.append_(JR.cat(JR.cat("&#", JR.str(nextInteger)), ";"));
            }
            index++;
        }
        return JR.toString(stringBuffer);
        }
    

        public Object[] integerArrayValue(String text)
        {
        this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().START), JR.str(text)), this, "integerArrayValue");
        BasicArrayList vector = new BasicArrayListD();
        int32 index = 0;
        while (index < JString.length(text))
        {
            char16 aChar = JString.charAt(text, index);
            if (aChar == ((char16)'&'))
            {
                if (JString.charAt(text, index + 1) == ((char16)'#'))
                {
                    int32 endIndex = JString.indexOf(text, ((char16)';'), index + 1);
                    if (endIndex != (-1))
                    {
                        String nextCharString = JString.substring(text, index + 2, endIndex);
                        this.logUtil.putF(JR.cat(JR.cat(JR.str(CommonLabels.getInstance().NEXT), " Char String: "), JR.str(nextCharString)), this, "integerArrayValue");
                        vector.add(JInteger.valueOf(JString.substring(nextCharString, index, JString.length(nextCharString))));
                        index = (index + JString.length(nextCharString)) + 3;
                        continue;
                    }
                }
            }
            vector.add(KeySingletonFactory.getHashtable().get(JString.valueOf(aChar)));
            index++;
        }
        Object[] integerArray = ((Object[])(Object)(vector.toArrayType(new Object[vector.size()])));
        return integerArray;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        for (int32 index = 0; index < ((int32)this.getKeyArray().Count); index++)
        {
            hashMap.put(JR.cat(JR.str(KeyboardActionScriptInputData.KEY), JR.str(index)), JInteger.toString(this.getKeyArray()[index]));
        }
        hashMap.put(KeyboardActionScriptInputData.DELAY_BETWEEN_KEYS, JInteger.toString(this.getDelayBetweenKeys()));
        hashMap.put(KeyboardActionScriptInputData.PRESS, JBoolean.toString(this.isPress()));
        hashMap.put(KeyboardActionScriptInputData.RELEASE, JBoolean.toString(this.isRelease()));
        this.logUtil.putF(JR.cat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()");
        return hashMap;
        }
    

        public override Node toXmlNode(Document document)
        {
        Node node = base.toXmlNode(document);
        node.appendChild(ModDomHelper.createNodeWithValueNodes(document, KeyboardActionScriptInputData.NAME, this.toHashMap()));
        return node;
        }
    

        public override void process(Object frame)
        {
        KeyboardInputAutomationProcessor.process(this);
        }
    

        public virtual void log()
        {
        this.logUtil.putF(JR.toString(this), this, "log");
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(base.toString());
        stringBuffer.append_(" Text: ");
        stringBuffer.append_(this.getText());
        stringBuffer.append_(" isPress: ");
        stringBuffer.appendboolean(this.isPress());
        stringBuffer.append_(" isRelease: ");
        stringBuffer.appendboolean(this.isRelease());
        stringBuffer.append_(" Between Key Delay: ");
        stringBuffer.appendint(this.getDelayBetweenKeys());
        return JR.toString(stringBuffer);
        }
    }
}

