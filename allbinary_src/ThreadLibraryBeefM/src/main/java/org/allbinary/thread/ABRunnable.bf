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

    public class ABRunnable : RunnableInterface
    {
        public bool running;

        public this()
        {
            this.jfields_ABRunnable();
        }

        public void jfields_ABRunnable()
        {
            this.running = false;
        }
    

        public virtual void setThread(Thread thread)
        {
        }
    

        public virtual bool isRunning()
        {
        return this.running;
        }
    

        public virtual void setRunning(bool running)
        {
        this.running = running;
        }
    

        public virtual void run()
        {
        }
    

        public virtual int32 getType()
        {
        return -1;
        }
    }
}

