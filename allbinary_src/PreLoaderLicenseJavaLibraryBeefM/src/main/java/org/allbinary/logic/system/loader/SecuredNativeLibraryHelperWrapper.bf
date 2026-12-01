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

    public class SecuredNativeLibraryHelperWrapper : NativeLibraryHelperWrapper
    {
        public SecuredNativeLibraryInterface securedNativeLibraryInterface;
    

        public this(SecuredNativeLibraryInterface securedNativeLibraryInterface) : base(securedNativeLibraryInterface.getLibraryName())
        {
        
        this.securedNativeLibraryInterface = securedNativeLibraryInterface;
        }
    

        public virtual bool unlock(AbeClientInformationInterface abeClientInformation)
        {
        return this.securedNativeLibraryInterface.unlock(AbKeys.getInstance().getKey(abeClientInformation, this.securedNativeLibraryInterface.getName()));
        }
    }
}

