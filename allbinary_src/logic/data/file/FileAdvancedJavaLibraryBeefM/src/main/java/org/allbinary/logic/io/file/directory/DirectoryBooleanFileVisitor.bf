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

    public class DirectoryBooleanFileVisitor : VisitorInterface
    {
    

        public this()
        {
        }
    

        public virtual Object visit(Object anyType)
        {
        return ((Object)(this.visit(((AbFile)(Object)(anyType)))));
        }
    

        public virtual Object visit(AbFile file)
        {
        if (file.isDirectory())
        {
            return true;
        }
        return false;
        }
    }
}

