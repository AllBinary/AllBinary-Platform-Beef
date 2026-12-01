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

    public class FileExtensionData
    {
        public String DOT_JAVA_SOURCE;
        public String JAVA_SOURCE;
        public static FileExtensionData instance;

        static this()
        {
            FileExtensionData.instance = new FileExtensionData();
        }

        public void jfields_FileExtensionData()
        {
            this.DOT_JAVA_SOURCE = ".java";
            this.JAVA_SOURCE = "java";
        }
    

        public static FileExtensionData getInstance()
        {
        return FileExtensionData.instance;
        }
    

        public this()
        {
            this.jfields_FileExtensionData();
        }
    }
}

