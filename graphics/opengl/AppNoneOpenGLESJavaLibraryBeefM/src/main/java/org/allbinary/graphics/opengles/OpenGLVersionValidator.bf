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

    public class OpenGLVersionValidator
    {
        public int32 EGL_CONTEXT_CLIENT_VERSION_VALUE;
        public static OpenGLVersionValidator instance;

        static this()
        {
            OpenGLVersionValidator.instance = new OpenGLVersionValidator();
        }

        public this()
        {
            this.jfields_OpenGLVersionValidator();
        }

        public void jfields_OpenGLVersionValidator()
        {
            this.EGL_CONTEXT_CLIENT_VERSION_VALUE = -1;
        }
    

        public static OpenGLVersionValidator getInstance()
        {
        return OpenGLVersionValidator.instance;
        }
    

        public virtual bool isGL31OrHigher()
        {
        return false;
        }
    

        public virtual bool isAvailable(String glVersionRequired)
        {
        return false;
        }
    

        public virtual void setShaderComposite(ShaderComposite shaderComposite, Object anyType)
        {
        }
    }
}

