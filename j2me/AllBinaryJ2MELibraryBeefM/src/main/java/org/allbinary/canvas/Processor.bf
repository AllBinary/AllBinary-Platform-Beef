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

    public class Processor
    {
        public static Processor SINGLETON;

        static this()
        {
            Processor.SINGLETON = new Processor();
        }

        public this()
        {
        }
    

        public static Processor getInstance()
        {
        return Processor.SINGLETON;
        }
    

        public virtual void process()
        {
        }
    

        public virtual void processt(int64 timeDelta)
        {
        }
    }
}

