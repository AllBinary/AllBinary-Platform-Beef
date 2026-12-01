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

    public class CustomLoaderHelperFactory : TagHelperFactoryInterface
    {
        public const String CLASSNAME = "admin.taghelpers.CustomLoaderHelper";
        public const String FACTORYNAME = "CustomLoaderHelperFactory";
    

        public this()
        {
        }
    

        public virtual Object getInstance(HashMap hashMap, PageContext pageContext)
        {
        AbeClientInformationInterface abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        return HelperFactory.getInstance(abeClientInformation, CustomLoaderHelperFactory.FACTORYNAME, CustomLoaderHelperFactory.CLASSNAME, hashMap, pageContext);
        }
    

        public virtual Object getInstance(AbeClientInformationInterface abeClientInformation)
        {
        return HelperFactory.getInstance(abeClientInformation, CustomLoaderHelperFactory.FACTORYNAME, CustomLoaderHelperFactory.CLASSNAME);
        }
    }
}

