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

    public class AuthenticationRequestHelperFactory : TagHelperFactoryInterface
    {
        public const String CLASSNAME = "admin.taghelpers.AuthenticationRequestHelper";
        public const String FACTORYNAME = "AuthenticationRequestHelperFactory";
    

        public this()
        {
        }
    

        public virtual Object getInstance(HashMap hashMap, PageContext pageContext)
        {
        return HelperFactory.getInstance(AuthenticationRequestHelperFactory.FACTORYNAME, AuthenticationRequestHelperFactory.CLASSNAME, hashMap, pageContext);
        }
    

        public virtual Object getInstance(HashMap hashMap, HttpServletRequest httpServletRequest)
        {
        return HelperFactory.getInstance(AuthenticationRequestHelperFactory.FACTORYNAME, AuthenticationRequestHelperFactory.CLASSNAME, hashMap, httpServletRequest);
        }
    }
}

