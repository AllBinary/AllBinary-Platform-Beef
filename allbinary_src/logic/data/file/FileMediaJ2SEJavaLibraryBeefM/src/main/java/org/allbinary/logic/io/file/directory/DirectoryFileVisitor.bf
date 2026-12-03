// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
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

    public class DirectoryFileVisitor : VisitorInterface, FileFilter
    {
    

        public this()
        {
        }
    

        public virtual bool accept(File arg0)
        {
        return JR.booleanValue((((Object)(this.visit(((Object)(arg0)))))));
        }
    

        public virtual Object visit(Object anyType)
        {
        File file = ((File)(Object)(anyType));
        int32 index = 1;
        File aFile = file.getParentFile();
        while (((aFile = aFile.getParentFile())) != null)
        {
            index++;
        }
        if (file.isDirectory() && (index < 5))
        {
            return true;
        }
        return false;
        }
    }
}

