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

    public class InitDbHelperFactory
    {
        public const String CLASSNAME = "org.allbinary.business.installer.InitDbCrypted";
    

        public this()
        {
        }
    

        public static Object getInstance(AbeClientInformationInterface abeClientInformation, DatabaseConnectionInfoInterface databaseConnectionInfoInterface)
        {
        Object[] params_ = new Object[1];
        String[] classes = new String[1];
        classes[0] = "DatabaseConnectionInfoInterface";
        params_[0] = ((Object)(databaseConnectionInfoInterface));
        Object anyType = AbeFactory.getInstance().getInstance(abeClientInformation, InitDbHelperFactory.CLASSNAME, classes, params_);
        return anyType;
        }
    

        public static Object getInstance(AbeClientInformationInterface abeClientInformation)
        {
        Object anyType = AbeFactory.getInstance().getInstance(abeClientInformation, InitDbHelperFactory.CLASSNAME, null, null);
        return anyType;
        }
    }
}

