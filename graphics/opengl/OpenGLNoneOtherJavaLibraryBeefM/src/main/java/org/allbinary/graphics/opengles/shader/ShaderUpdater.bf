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

    public class ShaderUpdater
    {
        public CommonStrings commonStrings;
        public RendererStrings rendererStrings;
        public static ShaderUpdater instance;

        static this()
        {
            ShaderUpdater.instance = new ShaderUpdater();
        }

        public this()
        {
            this.jfields_ShaderUpdater();
        }

        public void jfields_ShaderUpdater()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.rendererStrings = RendererStrings.getInstance();
        }
    

        public static ShaderUpdater getInstance()
        {
        return ShaderUpdater.instance;
        }
    

        public virtual void onSurfaceCreated(GL10 gl, EGLConfig eglConfig)
        {
        }
    }
}

