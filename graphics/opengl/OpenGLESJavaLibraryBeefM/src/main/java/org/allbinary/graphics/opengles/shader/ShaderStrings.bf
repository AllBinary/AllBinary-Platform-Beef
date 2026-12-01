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

    public class ShaderStrings
    {
        public String NO_PROGRAM_HANDLE;
        public String UNIFORM_BLOCK_HANDLE;
        public String UNIFORM_HANDLE;
        public String UNIFORM_ATTRIBUTE_HANDLE;
        public static ShaderStrings instance;

        static this()
        {
            ShaderStrings.instance = new ShaderStrings();
        }

        public this()
        {
            this.jfields_ShaderStrings();
        }

        public void jfields_ShaderStrings()
        {
            this.NO_PROGRAM_HANDLE = "No program handle";
            this.UNIFORM_BLOCK_HANDLE = "Uniform Block Handle: ";
            this.UNIFORM_HANDLE = "Uniform Handle: ";
            this.UNIFORM_ATTRIBUTE_HANDLE = "Uniform Attribute Handle: ";
        }
    

        public static ShaderStrings getInstance()
        {
        return ShaderStrings.instance;
        }
    }
}

