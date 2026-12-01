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

    public class OpenGLESDeviceImageTranslate : OpenGLESImageTranslate
    {
        public float translateX;
        public float translateY;
        public float translateX2;
        public float translateY2;

        public this()
        {
            this.jfields_OpenGLESDeviceImageTranslate();
        }

        public void jfields_OpenGLESDeviceImageTranslate()
        {
            this.translateX = 0.0f;
            this.translateY = 0.0f;
            this.translateX2 = 0.0f;
            this.translateY2 = 0.0f;
        }
    

        public override void translate(GL10 gl, OpenGLESImage openGLESImage, float x, float y)
        {
        openGLESImage.imageProcessor.translate(gl, this.translateX + (openGLESImage.openGLESImageProperties.scaleX * x), this.translateY + (openGLESImage.openGLESImageProperties.scaleY * y));
        }
    

        public override void translate2(GL10 gl, OpenGLESImage openGLESImage)
        {
        openGLESImage.imageProcessor.translate(gl, this.translateX2, this.translateY2);
        }
    }
}

