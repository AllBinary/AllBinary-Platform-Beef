// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class NullABRunnable : ABRunnable
    {
        public static NullABRunnable instance;

        static this()
        {
            NullABRunnable.instance = new NullABRunnable();
        }

        public this()
        {
        }
    

        public static NullABRunnable getInstance()
        {
        return NullABRunnable.instance;
        }
    

        public override bool isRunning()
        {
        return false;
        }
    }
}

