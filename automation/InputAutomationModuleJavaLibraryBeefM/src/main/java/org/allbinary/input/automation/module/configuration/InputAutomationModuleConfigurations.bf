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

    public class InputAutomationModuleConfigurations
    {
        public LogUtil logUtil;
        public HashMap hashMap;

        public void jfields_InputAutomationModuleConfigurations()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(AbeClientInformationInterface abeClientInformation, File file)
        {
            this.jfields_InputAutomationModuleConfigurations();
        this.setHashMap(new HashMap());
        int8[] bytes = new int8[100000];
        FileInputStream idFile = new FileInputStream(file);
        int32 length = idFile.read(bytes);
        String data = JString.newString(bytes);
        int32 endIndex = JString.lastIndexOf(data, (int32)(((char16)'>')));
        Document document = DomDocumentHelper.create(JString.substring(data, 0, endIndex + 1));
        NodeList nodeList = document.getElementsByTagName(NewInputAutomationModulesData.NAME);
        if (nodeList.getLength() > 0)
        {
            NodeList nameNodeList = document.getElementsByTagName(InputAutomationModuleData.NAME);
            this.logUtil.putF(JR.cat("Number Of Module(s) Specified: ", JR.str(nameNodeList.getLength())), this, "Contructor");
            for (int32 index = 0; index < nameNodeList.getLength(); index++)
            {
                Node node = nameNodeList.item(index);
                this.add(new InputAutomationModuleConfiguration(abeClientInformation, node));
            }
        }
        }
    

        public this(AbeClientInformationInterface abeClientInformation, Document document)
        {
            this.jfields_InputAutomationModuleConfigurations();
        this.setHashMap(new HashMap());
        NodeList nameNodeList = document.getElementsByTagName(InputAutomationModuleData.NAME);
        this.logUtil.putF(JR.cat("Number Of Module(s) Specified: ", JR.str(nameNodeList.getLength())), this, "Contructor");
        for (int32 index = 0; index < nameNodeList.getLength(); index++)
        {
            Node node = nameNodeList.item(index);
            this.add(new InputAutomationModuleConfiguration(abeClientInformation, node));
        }
        }
    

        public this(List inputAutomationModuleConfigurationList)
        {
            this.jfields_InputAutomationModuleConfigurations();
        this.setHashMap(new HashMap());
        int32 size = inputAutomationModuleConfigurationList.size();
        InputAutomationModuleConfiguration inputAutomationModuleConfiguration = null;
        for (int32 index = 0; index < size; index++)
        {
            inputAutomationModuleConfiguration = inputAutomationModuleConfigurationList.get(index);
            this.add(inputAutomationModuleConfiguration);
        }
        }
    

        public this()
        {
            this.jfields_InputAutomationModuleConfigurations();
        this.setHashMap(new HashMap());
        }
    

        public virtual void add(InputAutomationModuleConfiguration inputAutomationModuleConfiguration)
        {
        this.getHashMap().put(inputAutomationModuleConfiguration.getClassName(), inputAutomationModuleConfiguration);
        }
    

        public virtual void remove(InputAutomationModuleConfiguration inputAutomationModuleConfiguration)
        {
        this.getHashMap().remove(inputAutomationModuleConfiguration.getClassName());
        }
    

        public virtual HashMap getHashMap()
        {
        return this.hashMap;
        }
    

        public virtual void setHashMap(HashMap hashMap)
        {
        this.hashMap = hashMap;
        }
    }
}

