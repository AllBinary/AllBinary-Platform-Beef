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

    public class BasicFileFilterUtil
    {
    

        public this()
        {
        }
    

        public static FileFilter getInstance(String extension_)
        {
        BasicArrayList vector = new BasicArrayListD();
        vector.add(extension_);
        IncludeFileExtensionsBooleanFileVisitor includeFileExtensionsBooleanFileVisitor = new IncludeFileExtensionsBooleanFileVisitor(vector);
        return ((FileFilter)(Object)(new VisitorFileFilter(includeFileExtensionsBooleanFileVisitor)));
        }
    }
}

