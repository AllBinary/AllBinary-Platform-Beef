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

    public class SWTProcessor
    {
        public Runnable runnable;
        public static SWTProcessor instance;

        static this()
        {
            SWTProcessor.instance = new SWTProcessor();
        }

        public void jfields_SWTProcessor()
        {
            this.runnable = NullRunnable.getInstance();
        }
    

        public static SWTProcessor getInstance()
        {
        return SWTProcessor.instance;
        }
    

        public this()
        {
            this.jfields_SWTProcessor();
        }
    

        public virtual void process(EclipseDisplay display)
        {
        display.sleep();
        }
    }
}

