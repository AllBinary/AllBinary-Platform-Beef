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

    public class WithNormalAttributePointerOpenGLProcessor : ObjectThreedOpenGLProcessor
    {
        public static WithNormalAttributePointerOpenGLProcessor instance;

        static this()
        {
            WithNormalAttributePointerOpenGLProcessor.instance = new WithNormalAttributePointerOpenGLProcessor();
        }
    

        public static WithNormalAttributePointerOpenGLProcessor getInstance()
        {
        return WithNormalAttributePointerOpenGLProcessor.instance;
        }
    

        public this()
        {
        }
    

        public override void process(GL10 gl, Object aObject3d)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    }
}

