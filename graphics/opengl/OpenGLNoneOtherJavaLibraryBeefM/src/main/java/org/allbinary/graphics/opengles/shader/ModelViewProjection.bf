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

    public class ModelViewProjection
    {
        public static ModelViewProjection instance;

        static this()
        {
            ModelViewProjection.instance = new ModelViewProjection();
        }

        public this()
        {
        }
    

        public static ModelViewProjection getInstance()
        {
        return ModelViewProjection.instance;
        }
    

        public virtual float[] get()
        {
        return NullUtil.getInstance().NULL_FLOAT_ARRAY;
        }
    }
}

