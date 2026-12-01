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

    public class OpenGLESImageDraw
    {
        public static OpenGLESImageDraw instance;

        static this()
        {
            OpenGLESImageDraw.instance = new OpenGLESImageDraw();
        }

        public this()
        {
        }
    

        public static OpenGLESImageDraw getInstance()
        {
        return OpenGLESImageDraw.instance;
        }
    

        public virtual void drawRegion(GL10 gl, int32 viewHeight, float x_src, float y_src, float width, float height, int32 x, int32 y, int32 z)
        {
        }
    

        public virtual void draw(GL10 gl, int32 x, int32 y, int32 z)
        {
        }
    }
}

