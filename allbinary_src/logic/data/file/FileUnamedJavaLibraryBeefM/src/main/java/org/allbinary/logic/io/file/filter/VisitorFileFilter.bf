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

    public class VisitorFileFilter : FileFilter
    {
        public VisitorInterface booleanVisitorInterface;
    

        public this(VisitorInterface booleanVisitorInterface)
        {
        this.booleanVisitorInterface = booleanVisitorInterface;
        }
    

        public virtual bool accept(File file)
        {
        AbFile abFile = FileWrapperUtil.wrapFile(file);
        bool isFileAcceptable = JR.booleanValue((((Object)(this.booleanVisitorInterface.visit(abFile)))));
        return isFileAcceptable || file.isDirectory();
        }
    

        public virtual bool accept(AbFile file)
        {
        bool isFileAcceptable = JR.booleanValue((((Object)(this.booleanVisitorInterface.visit(file)))));
        return isFileAcceptable || file.isDirectory();
        }
    }
}

