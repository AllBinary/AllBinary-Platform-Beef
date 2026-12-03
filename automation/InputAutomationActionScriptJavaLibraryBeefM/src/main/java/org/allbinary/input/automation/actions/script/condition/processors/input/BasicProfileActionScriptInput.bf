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

    public class BasicProfileActionScriptInput : BasicProfileActionScriptProcessor, ProfileActionScriptInputInterface
    {
        public LogUtil logUtil;
        public InputRobotInterface inputRobotInterface;
        public int32 time;

        public void jfields_BasicProfileActionScriptInput()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String label, Node node) : base(label, node)
        {
            this.jfields_BasicProfileActionScriptInput();
        
        this.logUtil.putF(JR.cat(JR.str(this.commonStrings.START), JR.str(label)), this, this.commonStrings.CONSTRUCTOR);
        Node actionNode = DomSearchHelper.getNode(GenericProfileActionScriptInputData.TYPE, node.getChildNodes());
        String inputTypeString = DomNodeHelper.getTextNodeValue(actionNode);
        Node timeNode = DomSearchHelper.getNodeNoThrow(GenericProfileActionScriptInputData.DELAY, node.getChildNodes());
        if (timeNode != null)
        {
            String delayString = DomNodeHelper.getTextNodeValue(timeNode);
            this.setTime(JInteger.valueOf(delayString).intValue());
        }
        else
        {
            this.setTime(0);
        }
        this.setInputRobotInterface(InputRobotFactory.getInstance().get(inputTypeString));
        }
    

        public this(String label) : base(label)
        {
            this.jfields_BasicProfileActionScriptInput();
        
        this.logUtil.putF(JR.cat(JR.str(this.commonStrings.START), JR.str(label)), this, this.commonStrings.CONSTRUCTOR);
        InputRobotFactory inputRobotFactory = InputRobotFactory.getInstance();
        ABHashtable hashtable = ((ABHashtable)(Object)(inputRobotFactory.get()));
        Set set = hashtable.keySet();
        Iterator iterator = set.iterator();
        this.setInputRobotInterface(inputRobotFactory.get(((String)(Object)(iterator.next()))));
        this.setTime(0);
        }
    

        public virtual int32 getTime()
        {
        return this.time;
        }
    

        public virtual void setTime(int32 time)
        {
        this.time = time;
        }
    

        public virtual HashMap BasicProfileActionScriptInput_toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(GenericProfileActionScriptInputData.TYPE, this.getInputRobotInterface().getName());
        hashMap.put(GenericProfileActionScriptInputData.DELAY, JInteger.toString(this.getTime()));
        this.logUtil.putF(JR.cat("HashMap: ", JR.str(JR.toString(hashMap))), this, "toHashMap()");
        return hashMap;
        }
    

        public override Node toXmlNode(Document document)
        {
        Node node = ModDomHelper.createNodeWithValueNodes(document, GenericProfileActionScriptInputData.NAME, this.BasicProfileActionScriptInput_toHashMap());
        return node;
        }
    

        public virtual void setInputRobotInterface(InputRobotInterface inputRobotInterface)
        {
        this.inputRobotInterface = inputRobotInterface;
        }
    

        public virtual InputRobotInterface getInputRobotInterface()
        {
        return this.inputRobotInterface;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(base.toString());
        stringBuffer.append_(" Input Type: ");
        if (this.getInputRobotInterface() != null)
        {
            stringBuffer.append_(this.getInputRobotInterface().getName());
        }
        else
        {
            stringBuffer.append_(StringUtil.getInstance().NULL_STRING);
        }
        stringBuffer.append_(" Time: ");
        stringBuffer.appendlong(this.getTime());
        return JR.toString(stringBuffer);
        }
    }
}

