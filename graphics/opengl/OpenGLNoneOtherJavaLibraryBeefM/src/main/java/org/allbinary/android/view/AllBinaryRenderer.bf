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

    public class AllBinaryRenderer
    {
        public static AllBinaryRenderer instance;

        static this()
        {
            AllBinaryRenderer.instance = new AllBinaryRenderer();
        }

        public this()
        {
        }
    

        public static AllBinaryRenderer getInstance()
        {
        return AllBinaryRenderer.instance;
        }
    

        public virtual void setRunnable(Runnable runnable)
        {
        }
    

        public virtual void clearRunnable()
        {
        }
    }
}

