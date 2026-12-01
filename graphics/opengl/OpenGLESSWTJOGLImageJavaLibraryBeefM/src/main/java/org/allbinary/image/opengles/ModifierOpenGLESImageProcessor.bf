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

    public class ModifierOpenGLESImageProcessor : OpenGLESImageProcessor
    {
        public static ModifierOpenGLESImageProcessor instanceC;

        static this()
        {
            ModifierOpenGLESImageProcessor.instanceC = new ModifierOpenGLESImageProcessor();
        }

        public this()
        {
        }
    

        public static ModifierOpenGLESImageProcessor getInstance()
        {
        return ModifierOpenGLESImageProcessor.instanceC;
        }
    

        public override void colorMask(GL10 gl, float red, float green, float blue, float alpha)
        {
        gl.glColor4f(red, green, blue, alpha);
        }
    }
}

