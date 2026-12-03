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

    public class InputAutomationModuleConfiguration
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String className;
        public String name;
        public InputAutomationModuleFactoryInterface inputAutomationModuleInterface;

        public void jfields_InputAutomationModuleConfiguration()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_InputAutomationModuleConfiguration();
        }
    

        public this(AbeClientInformationInterface abeClientInformation, Node node)
        {
            this.jfields_InputAutomationModuleConfiguration();
        this.init(abeClientInformation, node);
        }
    

        public this(AbeClientInformationInterface abeClientInformation, String name, String className)
        {
            this.jfields_InputAutomationModuleConfiguration();
        this.setName(name);
        this.setClassName(className);
        this.init(abeClientInformation);
        }
    

        public this(InputAutomationModuleFactoryInterface inputAutomationModuleInterface)
        {
            this.jfields_InputAutomationModuleConfiguration();
        this.setInputAutomationModuleInterface(inputAutomationModuleInterface);
        this.setClassName(JR.getClass(this.inputAutomationModuleInterface));
        }
    

        public virtual void init(AbeClientInformationInterface abeClientInformation, Node node)
        {
        NodeList nodeList = node.getChildNodes();
        if (nodeList != null)
        {
            Node classNameNode = DomSearchHelper.getNode(DynamicObjectData.NAME, nodeList);
            if (classNameNode != null)
            {
                this.setClassName(DomNodeHelper.getTextNodeValue(classNameNode));
                this.init(abeClientInformation);
            }
            else
            {
                this.logUtil.putF("Class Node Null", this, this.commonStrings.INIT);
            }
        }
        else
        {
            this.logUtil.putF(JR.cat(JR.str(InputAutomationData.NAME), " Node Has No Children"), this, "Contructor");
        }
        }
    

        public virtual void init(AbeClientInformationInterface abeClientInformation)
        {
        {
            this.logUtil.putF(JR.cat("Name: ", JR.str(this.getName())), this, this.commonStrings.INIT);
            this.logUtil.putF(JR.cat("ClassName: ", JR.str(this.className)), this, this.commonStrings.INIT);
            this.setInputAutomationModuleInterface(((InputAutomationModuleFactoryInterface)(Object)(AbeFactory.getInstance().getInstance(abeClientInformation, this.getClassName()))));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            { JR.Throw(new JRuntimeException()); return; }
        }
        }
    

        public virtual Node toDomNode(Document document)
        {
        Node node = document.createElement(InputAutomationModuleData.NAME);
        Node classNameNode = ModDomHelper.createTextNode(document, DynamicObjectData.NAME, this.getClassName());
        node.appendChild(classNameNode);
        return node;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setName(String name)
        {
        this.logUtil.putF(JR.cat("Name: ", JR.str(name)), this, "setName");
        this.name = name;
        }
    

        public virtual String getClassName()
        {
        return this.className;
        }
    

        public virtual void setClassName(String className)
        {
        this.logUtil.putF(JR.cat("ClassName : ", JR.str(className)), this, "setClassName");
        this.className = className;
        }
    

        public virtual InputAutomationModuleFactoryInterface getInputAutomationModuleInterface()
        {
        return this.inputAutomationModuleInterface;
        }
    

        public virtual void setInputAutomationModuleInterface(InputAutomationModuleFactoryInterface inputAutomationModuleInterface)
        {
        this.logUtil.putF(JR.cat("InputAutomationModuleFactoryInterface : ", JR.str(inputAutomationModuleInterface)), this, "setInputAutomationModuleInterface");
        this.inputAutomationModuleInterface = inputAutomationModuleInterface;
        this.setName(this.inputAutomationModuleInterface.getName());
        }
    }
}

