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

    public class OpenGLESImageProcessor
    {
        public static OpenGLESImageProcessor instance;

        static this()
        {
            OpenGLESImageProcessor.instance = new OpenGLESImageProcessor();
        }

        public this()
        {
        }
    

        public static OpenGLESImageProcessor getInstance()
        {
        return OpenGLESImageProcessor.instance;
        }
    

        public virtual void translate(GL10 gl, float translateX, float translateY)
        {
        gl.glTranslatef(translateX, translateY, 0);
        }
    

        public virtual void rotate(GL10 gl, float angle)
        {
        gl.glRotatef(-((angle)), 0, 0, 1);
        }
    

        public virtual void scale(GL10 gl, float scaleX, float scaleY)
        {
        gl.glScalef(scaleX, scaleY, 1);
        }
    

        public virtual void colorMask(GL10 gl, float red, float green, float blue, float alpha)
        {
        }
    }
}

