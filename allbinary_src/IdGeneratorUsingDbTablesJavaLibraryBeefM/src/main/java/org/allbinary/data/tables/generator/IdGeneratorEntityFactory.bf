// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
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

    public class IdGeneratorEntityFactory
    {
    

        public this()
        {
        }
    

        public static IdGeneratorEntityInterface getInstance()
        {
        {
            return ((IdGeneratorEntityInterface)(Object)(new IdGeneratorEntity()));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, "ServerLicenseRequestEntityFactory", commonStrings.GET_INSTANCE, e);
            return null;
        }
        }
    }
}

