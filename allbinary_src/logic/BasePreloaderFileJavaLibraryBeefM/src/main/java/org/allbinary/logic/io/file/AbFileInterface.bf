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

    public interface AbFileInterface
    {
        bool canRead();
        bool canWrite();
        bool createNewFile();
        bool delete_();
        void deleteOnExit();
        bool exists();
        String getAbsolutePath();
        String getCanonicalPath();
        String getParent();
        String getPath();
        bool isAbsolute();
        bool isDirectory();
        bool isFile();
        bool isHidden();
        int64 lastModified();
        int64 length();
        String[] list();
        String[] listWithFilter(FilenameFilter filter);
        bool mkdir();
        bool mkdirs();
        bool setLastModified(int64 time);
        bool setReadOnly();
        URI toURI();
    }
}

