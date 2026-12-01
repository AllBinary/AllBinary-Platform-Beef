// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2011 AllBinary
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

    public class OpenGLCapabilities
    {
        public bool CUSTOM_GL_SURFACE_VIEW;
        public String VERSION_1_0;
        public String VERSION_1_1;
        public String VERSION_2_0;
        public String VERSION_3_0;
        public String VERSION_3_1;
        public String VERSION_3_2;
        public String VERSION_HIGHER_THAN_EXISTS;
        public String glVersion;
        public int32 shaderVersion;
        public String glInstanceVersion;
        public int32 maxTextureSize;
        public static OpenGLCapabilities instance;

        static this()
        {
            OpenGLCapabilities.instance = new OpenGLCapabilities();
        }

        public void jfields_OpenGLCapabilities()
        {
            this.CUSTOM_GL_SURFACE_VIEW = true;
            this.VERSION_1_0 = "1.0";
            this.VERSION_1_1 = "1.1";
            this.VERSION_2_0 = "2.0";
            this.VERSION_3_0 = "3.0";
            this.VERSION_3_1 = "3.1";
            this.VERSION_3_2 = "3.2";
            this.VERSION_HIGHER_THAN_EXISTS = "999.999";
            this.glVersion = StringUtil.getInstance().EMPTY_STRING;
            this.shaderVersion = 0;
            this.glInstanceVersion = StringUtil.getInstance().EMPTY_STRING;
            this.maxTextureSize = 64;
        }
    

        public static OpenGLCapabilities getInstance()
        {
        return OpenGLCapabilities.instance;
        }
    

        public this()
        {
            this.jfields_OpenGLCapabilities();
        }
    

        public virtual bool isInitialized()
        {
        return true;
        }
    

        public virtual void initCapabilities(Object gl)
        {
        }
    

        public virtual bool isGlExtensionDrawTexture()
        {
        return false;
        }
    

        public virtual String getGlVersion()
        {
        return this.glVersion;
        }
    

        public virtual bool isVertexBufferObjectSupport()
        {
        return false;
        }
    

        public virtual bool isTextureSizeValid(int32 widthAndHeight)
        {
        return true;
        }
    }
}

