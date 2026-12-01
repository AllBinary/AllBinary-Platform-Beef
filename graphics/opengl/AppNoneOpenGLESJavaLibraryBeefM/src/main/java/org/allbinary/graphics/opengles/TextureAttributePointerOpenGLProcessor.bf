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

    public class TextureAttributePointerOpenGLProcessor : ObjectThreedOpenGLProcessor
    {
        public static TextureAttributePointerOpenGLProcessor instance;

        static this()
        {
            TextureAttributePointerOpenGLProcessor.instance = new TextureAttributePointerOpenGLProcessor();
        }
    

        public static TextureAttributePointerOpenGLProcessor getInstance()
        {
        return TextureAttributePointerOpenGLProcessor.instance;
        }
    

        public this()
        {
        }
    

        public override void process(GL10 gl, Object anyType)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    }
}

