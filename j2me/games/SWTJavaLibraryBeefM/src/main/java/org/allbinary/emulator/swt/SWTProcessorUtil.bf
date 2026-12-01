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

    public class SWTProcessorUtil
    {
        public SWTProcessor swtProcessor;
        public static SWTProcessorUtil instance;

        static this()
        {
            SWTProcessorUtil.instance = new SWTProcessorUtil();
        }

        public this()
        {
            this.jfields_SWTProcessorUtil();
        }

        public void jfields_SWTProcessorUtil()
        {
            this.swtProcessor = SWTProcessor.getInstance();
        }
    

        public static SWTProcessorUtil getInstance()
        {
        return SWTProcessorUtil.instance;
        }
    }
}

