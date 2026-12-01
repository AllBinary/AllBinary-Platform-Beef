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

    public class AppRendererShaderUpdaterFactory : ShaderUpdater
    {
        public ShaderComposite[] NULL_SHADER_COMPOSITE_ARRAY;
        public ShaderComposite[] shaderCompositeArray;
        public ShaderOpenGLProcessor[] shaderOpenGLProcessorArray;
        public static AppRendererShaderUpdaterFactory instanceC;

        static this()
        {
            AppRendererShaderUpdaterFactory.instanceC = new AppRendererShaderUpdaterFactory();
        }

        public this()
        {
            this.jfields_AppRendererShaderUpdaterFactory();
        }

        public void jfields_AppRendererShaderUpdaterFactory()
        {
            this.NULL_SHADER_COMPOSITE_ARRAY = new ShaderComposite[0];
            this.shaderCompositeArray = this.NULL_SHADER_COMPOSITE_ARRAY;
            this.shaderOpenGLProcessorArray = new ShaderOpenGLProcessor[0];
        }
    

        public static AppRendererShaderUpdaterFactory getInstance()
        {
        return AppRendererShaderUpdaterFactory.instanceC;
        }
    

        public virtual ShaderOpenGLProcessor[] getTestShaders()
        {
        return this.shaderOpenGLProcessorArray;
        }
    

        public virtual void setShaderComposite(Object object3d)
        {
        }
    }
}

