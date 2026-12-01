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

    public class ShaderManager
    {
        public CommonStrings commonStrings;
        public String LOAD_SHADER;
        public String __VERSION__;
        public int32 GL_VERTEX_SHADER;
        public int32 GL_FRAGMENT_SHADER;
        public static ShaderManager instance;

        static this()
        {
            ShaderManager.instance = new ShaderManager(-1, -1);
        }

        public void jfields_ShaderManager()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.LOAD_SHADER = "loadShader";
            this.__VERSION__ = "__VERSION__";
        }
    

        public static ShaderManager getInstance()
        {
        return ShaderManager.instance;
        }
    

        public this(int32 GL_VERTEX_SHADER, int32 GL_FRAGMENT_SHADER)
        {
            this.jfields_ShaderManager();
        this.GL_VERTEX_SHADER = GL_VERTEX_SHADER;
        this.GL_FRAGMENT_SHADER = GL_FRAGMENT_SHADER;
        }
    

        public virtual int32 load(GL10 gl, String resource, String[] shaderAsStringArray, int32 shaderType)
        {
        return -1;
        }
    

        public virtual int32 loadShader(GL10 gl, String resource, BasicArrayList stringList, int32 shaderType)
        {
        return -1;
        }
    }
}

