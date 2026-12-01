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

    public class NullShaderComposite : ShaderComposite
    {
        public static NullShaderComposite instance;

        static this()
        {
            NullShaderComposite.instance = new NullShaderComposite_jAnon1(OpenGLCapabilities.getInstance().VERSION_2_0, new Shader[] (new Shader(), new Shader()), CompositeShaderUpdater.getInstance(), ShaderInitializer.getInstance(), ModelViewProjection.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance(), NullOpenGLProcessorFactory.getInstance());
        }
    

        public static ShaderComposite getInstance()
        {
        return NullShaderComposite.instance;
        }
    

        public this(String requiresOpenGLVersion, Shader[] shaderArray, CompositeShaderUpdater compositeShaderUpdater, ShaderInitializer shaderInitializer, ModelViewProjection modelViewProjection, OpenGLProcessor colorOpenGLProcessor, OpenGLProcessor vertexOpenGLProcessor, OpenGLProcessor disableProgramShaderOpenGLProcessor) : base(requiresOpenGLVersion, shaderArray, compositeShaderUpdater, shaderInitializer, modelViewProjection, colorOpenGLProcessor, vertexOpenGLProcessor, disableProgramShaderOpenGLProcessor)
        {
        
        this.useProgramShaderOpenGLProcessor = NullOpenGLProcessorFactory.getInstance();
        }
    }

    public class NullShaderComposite_jAnon1 : NullShaderComposite
    {

        public this(String ja1, Shader[] ja2, CompositeShaderUpdater ja3, ShaderInitializer ja4, ModelViewProjection ja5, OpenGLProcessor ja6, OpenGLProcessor ja7, OpenGLProcessor ja8) : base(ja1, ja2, ja3, ja4, ja5, ja6, ja7, ja8)
        {
        }

        public override void init(GL10 gl)
        {
        }
    }
}

