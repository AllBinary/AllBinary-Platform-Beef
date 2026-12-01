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

    public class Shader
    {
        public String shaderName;
        public BasicArrayList shaderStringList;
        public String shaderAsString;
        public int32 shaderHandle;

        public this()
        {
            this.jfields_Shader();
        }

        public void jfields_Shader()
        {
            this.shaderName = StringUtil.getInstance().EMPTY_STRING;
            this.shaderStringList = BasicArrayListUtil.getInstance().getImmutableInstance();
            this.shaderAsString = StringUtil.getInstance().EMPTY_STRING;
        }
    }
}

