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

    public class OpenGLESGraphicsCompositeFactory
    {
        public OpenGLESGraphicsFactory openGLESGraphicsFactory;
        public static OpenGLESGraphicsCompositeFactory instance;

        static this()
        {
            OpenGLESGraphicsCompositeFactory.instance = new OpenGLESGraphicsCompositeFactory();
        }

        public this()
        {
            this.jfields_OpenGLESGraphicsCompositeFactory();
        }

        public void jfields_OpenGLESGraphicsCompositeFactory()
        {
            this.openGLESGraphicsFactory = new OpenGLESGraphicsFactory();
        }
    

        public static OpenGLESGraphicsCompositeFactory getInstance()
        {
        return OpenGLESGraphicsCompositeFactory.instance;
        }
    

        public virtual void set(OpenGLESGraphicsFactory openGLESGraphicsFactory)
        {
        this.openGLESGraphicsFactory = openGLESGraphicsFactory;
        }
    

        public virtual OpenGLESGraphicsFactory get()
        {
        return this.openGLESGraphicsFactory;
        }
    }
}

