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

    public class InputAutomationModuleFactoryFactory
    {
        public LogUtil logUtil;
        public HashMap hashMap;
        public DefaultListModelHelper defaultListModelHelper;
        public HelpSetListener helpSetListenerInterface;

        public void jfields_InputAutomationModuleFactoryFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(InputAutomationModuleConfigurations inputAutomationModuleConfigurations, HelpSetListener helpSetListenerInterface)
        {
            this.jfields_InputAutomationModuleFactoryFactory();
        this.helpSetListenerInterface = helpSetListenerInterface;
        this.defaultListModelHelper = new DefaultListModelHelper();
        this.hashMap = StdUtil.getInstance().createHashMap();
        Collection collection = inputAutomationModuleConfigurations.getHashMap().values();
        Iterator iterator = collection.iterator();
        InputAutomationModuleConfiguration inputAutomationModuleConfiguration = null;
        while (iterator.hasNext())
        {
            inputAutomationModuleConfiguration = ((InputAutomationModuleConfiguration)(Object)(iterator.next()));
            this.add(inputAutomationModuleConfiguration);
        }
        this.defaultListModelHelper.initDefaultModelList();
        this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.cat("Loaded ", JR.str(this.hashMap.size())), "/"), JR.str(this.defaultListModelHelper.getListModel().getSize())), " Input Automation Modules"), this, "Contructor");
        }
    

        public void add(InputAutomationModuleConfiguration inputAutomationModuleConfiguration)
        {
        InputAutomationModuleFactoryInterface inputAutomationModuleInterface = inputAutomationModuleConfiguration.getInputAutomationModuleInterface();
        this.hashMap.put(inputAutomationModuleConfiguration.getName(), inputAutomationModuleInterface);
        this.defaultListModelHelper.add(inputAutomationModuleConfiguration.getName());
        HelpSet helpSet = inputAutomationModuleInterface.getHelpSet();
        if (!(JavaHelpSetNotifier.isNotified(helpSet)))
        {
            HelpSetEvent helpSetEvent = new HelpSetEvent(this, helpSet, HelpSetEvent.HELPSET_ADDED);
            this.helpSetListenerInterface.helpSetAdded(helpSetEvent);
        }
        }
    

        public virtual ListModel getListModel()
        {
        return ((ListModel)(Object)(this.defaultListModelHelper.getListModel()));
        }
    

        public virtual InputAutomationModuleFactoryInterface getInstance(String moduleName)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(JR.cat("Getting Module: ", JR.str(moduleName)), this, commonStrings.GET_INSTANCE);
        InputAutomationModuleFactoryInterface inputAutomationModuleFactoryInterface = ((InputAutomationModuleFactoryInterface)(Object)(this.hashMap.get(moduleName)));
        if (inputAutomationModuleFactoryInterface == null)
        {
            this.logUtil.putF(JR.cat(JR.cat("Module: ", JR.str(moduleName)), " was null"), this, commonStrings.GET_INSTANCE);
        }
        return inputAutomationModuleFactoryInterface;
        }
    }
}

