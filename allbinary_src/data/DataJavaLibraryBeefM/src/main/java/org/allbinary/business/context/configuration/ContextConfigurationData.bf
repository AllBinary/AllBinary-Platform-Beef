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

    public class ContextConfigurationData
    {
        public String NAME;
        public String UNCRYPTED_EXTENSION;
        public String ENCRYPTED_EXTENSION;
        public static ContextConfigurationData instance;

        static this()
        {
            ContextConfigurationData.instance = new ContextConfigurationData();
        }

        public void jfields_ContextConfigurationData()
        {
            this.NAME = "CONTEXT_CONFIGURATION_NAME";
            this.UNCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().UNCRYPTED_EXTENSION;
            this.ENCRYPTED_EXTENSION = CommonDataFileStrings.getInstance().ENCRYPTED_EXTENSION;
        }
    

        public static ContextConfigurationData getInstance()
        {
        return ContextConfigurationData.instance;
        }
    

        public this()
        {
            this.jfields_ContextConfigurationData();
        }
    }
}

