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

    public class InputAutomationConfigurationFactory
    {
        public LogUtil logUtil;
        public InputAutomationConfiguration inputAutomationConfiguration;
        public static InputAutomationConfigurationFactory instance;

        static this()
        {
            InputAutomationConfigurationFactory.instance = new InputAutomationConfigurationFactory();
        }

        public void jfields_InputAutomationConfigurationFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.inputAutomationConfiguration = null;
        }
    

        public static InputAutomationConfigurationFactory getInstance()
        {
        return InputAutomationConfigurationFactory.instance;
        }
    

        public this()
        {
            this.jfields_InputAutomationConfigurationFactory();
        }
    

        public virtual void init(AbeClientInformationInterface abeClientInformation)
        {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        String INPUT_AUTOMATION_CONFIGURATION = "InputAutomationConfiguration";
        File file = InputAutomationConfiguration.getFile();
        if (file.isFile())
        {
            logUtil.putF("LoadingConfiguration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
            JAXBContext jaxbContext = JAXBContext.newInstance("InputAutomationConfiguration");
            Unmarshaller unmarshaller = jaxbContext.createUnmarshaller();
            JAXBElement root = unmarshaller.unmarshal(new StreamSource(new FileInputStream(file)), "InputAutomationConfiguration");
            this.inputAutomationConfiguration = ((InputAutomationConfiguration)(Object)(root.getValue()));
            List inputAutomationModuleConfigurationList = this.inputAutomationConfiguration.getInputAutomationModuleConfigurationList();
            logUtil.putF(JR.cat(JR.cat(JR.cat("isInstalled: ", JR.str(this.inputAutomationConfiguration.isInstalled())), " inputAutomationModuleConfigurationList: "), JR.str(inputAutomationModuleConfigurationList)), INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
            if (inputAutomationModuleConfigurationList != null)
            {
                int32 size = inputAutomationModuleConfigurationList.size();
                InputAutomationModuleConfiguration inputAutomationModuleConfiguration = null;
                for (int32 index = 0; index < size; index++)
                {
                    inputAutomationModuleConfiguration = inputAutomationModuleConfigurationList.get(index);
                    inputAutomationModuleConfiguration.init(abeClientInformation);
                }
            }
            logUtil.putF("LoadedConfiguration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
        }
        else
        {
            logUtil.putF("New Configuration", INPUT_AUTOMATION_CONFIGURATION, commonStrings.INIT);
            this.inputAutomationConfiguration = new InputAutomationConfiguration();
        }
        }
    }
}

