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

    public class FileStreamFactory
    {
        public static Object SINGLETON;

        static this()
        {
            FileStreamFactory.SINGLETON = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public static FileStreamFactory getInstance()
        {
        if (JR.same(FileStreamFactory.SINGLETON, NullUtil.getInstance().NULL_OBJECT))
        {
            FileStreamFactory.SINGLETON = new FileStreamFactory();
        }
        return ((FileStreamFactory)(Object)(FileStreamFactory.SINGLETON));
        }
    

        public this()
        {
        }
    

        public virtual AbFileInputStream getFileInputStreamInstance(String path, String fileName)
        {
        AbPath FILEABPATH = new AbPath(path, fileName);
        AbFile file = AbFile.createAbFileFromAbPath(FILEABPATH);
        return AbFileInputStream.createFromAbFile(file);
        }
    

        public virtual AbFileOutputStream getFileOutputStreamInstance(String path, String fileName)
        {
        AbPath FILEABPATH = new AbPath(path, fileName);
        AbFile file = AbFile.createAbFileFromAbPath(FILEABPATH);
        if (file.exists())
        {
            file.delete_();
            file.createNewFile();
        }
        return AbFileOutputStream.createFromAbFile(file);
        }
    

        public virtual void delete_(String path, String fileName)
        {
        AbPath FILEABPATH = new AbPath(path, fileName);
        AbFile file = AbFile.createAbFileFromAbPath(FILEABPATH);
        file.delete_();
        }
    }
}

