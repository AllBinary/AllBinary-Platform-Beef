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

    public class ShaderManagerFactory
    {
        public static ShaderManagerFactory instance;

        static this()
        {
            ShaderManagerFactory.instance = new ShaderManagerFactory();
        }

        public this()
        {
        }
    

        public static ShaderManagerFactory getInstance()
        {
        return ShaderManagerFactory.instance;
        }
    

        public virtual ShaderManager create()
        {
        return ShaderManager.getInstance();
        }
    }
}

