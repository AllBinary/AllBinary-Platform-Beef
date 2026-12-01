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

    public class InitEmulatorFactory
    {
        public bool initEmulator;
        public static InitEmulatorFactory instance;

        static this()
        {
            InitEmulatorFactory.instance = new InitEmulatorFactory();
        }

        public this()
        {
            this.jfields_InitEmulatorFactory();
        }

        public void jfields_InitEmulatorFactory()
        {
            this.initEmulator = false;
        }
    

        public static InitEmulatorFactory getInstance()
        {
        return InitEmulatorFactory.instance;
        }
    

        public virtual void setInitEmulator(bool initEmulator)
        {
        this.initEmulator = initEmulator;
        }
    

        public virtual bool isInitEmulator()
        {
        return this.initEmulator;
        }
    }
}

