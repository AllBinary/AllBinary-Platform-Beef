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

    public class FileFactory
    {
        public static FileFactory instance;

        static this()
        {
            FileFactory.instance = new FileFactory();
        }

        public this()
        {
        }
    

        public static FileFactory getInstance()
        {
        return FileFactory.instance;
        }
    

        public virtual AbFile getInstance(String filePath)
        {
        return AbFile.createAbFileFromRawPath(filePath);
        }
    

        public virtual AbFile getInstance(AbFile file, String childFilePath)
        {
        return AbFile.createAbFileWithChild(file, childFilePath);
        }
    

        public virtual bool isFile(String path)
        {
        AbFile file = AbFile.createAbFile(path);
        if (file.exists())
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    }
}

