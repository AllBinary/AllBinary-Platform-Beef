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

    public class UserConfigurationInterfaceFactory
    {
        public const String configurationName = "DefaultUserConfiguration";
    

        public this()
        {
        }
    

        public static UserConfigurationInterface getInstance(Document document)
        {
        Node configurationNode = DomSearchHelper.getNode(UserConfigurationData.NAME, document.getChildNodes());
        return ((UserConfigurationInterface)(Object)(new UserConfigurationView(configurationNode).getUserConfigurationInterface()));
        }
    

        public static UserConfigurationInterface getInstance(UserRole userRole)
        {
        AbPath abPath = new AbPath(JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(FREEBLISKET_PATH_GLOBALS.getInstance().USERCONFIGURATIONPATH)), JR.cat(JR.cat(JR.cat(JR.str(UserConfigurationInterfaceFactory.configurationName), JR.str(JR.toString(userRole))), JR.str(AbPathData.getInstance().EXTENSION_SEP)), JR.str(UserConfigurationData.UNCRYPTED_EXTENSION)));
        String documentString = new CryptFileReader(UserConfigurationData.UNCRYPTED_EXTENSION, UserConfigurationData.ENCRYPTED_EXTENSION).get(abPath);
        Document document = DomDocumentHelper.create(documentString);
        return UserConfigurationInterfaceFactory.getInstance(document);
        }
    

        public static UserConfigurationInterface getInstance()
        {
        return new UserConfiguration();
        }
    }
}

