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

    public class ShaderInitializer
    {
        public CommonStrings commonStrings;
        public static ShaderInitializer instance;

        static this()
        {
            ShaderInitializer.instance = new ShaderInitializer();
        }

        public this()
        {
            this.jfields_ShaderInitializer();
        }

        public void jfields_ShaderInitializer()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static ShaderInitializer getInstance()
        {
        return ShaderInitializer.instance;
        }
    

        public virtual int32 init(GL10 gl, Shader[] shader, String[] attributeArray)
        {
        return -1;
        }
    }
}

