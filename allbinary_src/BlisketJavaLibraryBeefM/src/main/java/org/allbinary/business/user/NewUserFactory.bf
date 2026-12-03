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

    public class NewUserFactory
    {
    

        public this()
        {
        }
    

        public static UserInterface getInstance()
        {
        return new User();
        }
    

        public static UserInterface getInstance(TransformInfoInterface transformInfoInterface)
        {
        TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(transformInfoInterface));
        HttpServletRequest httpServletRequest = ((HttpServletRequest)(Object)(httpTransformInfoInterface.getPageContext().getRequest()));
        HashMap hashMap = new RequestParams(httpServletRequest).toHashMap();
        String role = ((String)(Object)(httpTransformInfoInterface.getPropertiesHashMap().get(JString.toString(UserRoleData.NAME))));
        hashMap.put(JString.toString(UserRoleData.NAME), role);
        return CreateUserFactory.getInstance(hashMap);
        }
    

        public static UserInterface getInstance(HttpServletRequest httpServletRequest, HashMap propertiesHashMap)
        {
        if (propertiesHashMap != null)
        {
            HashMap requestHashMap = new RequestParams(httpServletRequest).toHashMap();
            String roleString = ((String)(Object)(propertiesHashMap.get(JString.toString(UserRoleData.NAME))));
            requestHashMap.put(JString.toString(UserRoleData.NAME), roleString);
            return CreateUserFactory.getInstance(requestHashMap);
        }
        else
        {
            { JR.Throw(new JException("Null HashMap")); return default; }
        }
        }
    }
}

