// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class PlatformRecordIdUtil
    {
        public String PLATFORM_SHORT_NAME;
        public static PlatformRecordIdUtil instance;

        static this()
        {
            PlatformRecordIdUtil.instance = new PlatformRecordIdUtil();
        }

        public this()
        {
            this.jfields_PlatformRecordIdUtil();
        }

        public void jfields_PlatformRecordIdUtil()
        {
            this.PLATFORM_SHORT_NAME = "HTML";
        }
    

        public static PlatformRecordIdUtil getInstance()
        {
        return PlatformRecordIdUtil.instance;
        }
    

        public virtual String getRecordId(AbeClientInformationInterface abeClientInformation, String baseRecordId)
        {
        return JR.toString(new StringMaker().append_(abeClientInformation.toShortString()).append_(CommonSeps.getInstance().UNDERSCORE).append_(this.PLATFORM_SHORT_NAME).append_(baseRecordId));
        }
    }
}

