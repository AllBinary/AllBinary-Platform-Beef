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

    public class AbFile : AbFileInterface
    {
        public File file;
        public static AbFile NULL_FILE;

        static this()
        {
            AbFile.NULL_FILE = AbFile.createAbFileFromRawPath(StringUtil.getInstance().EMPTY_STRING);
        }
    

        public static AbFile createAbFileWithChild(AbFile file, String childPathName)
        {
        return new AbFile(new File(file.getFile(), childPathName));
        }
    

        public static AbFile createAbFile(String filePath)
        {
        return new AbFile(new File(new AbPath(filePath, StringUtil.getInstance().EMPTY_STRING).toFileSystemString()));
        }
    

        public static AbFile createAbFilePathAndName(String filePath, String fileName)
        {
        return new AbFile(new File(new AbPath(filePath, StringUtil.getInstance().EMPTY_STRING).toFileSystemString(), fileName));
        }
    

        public static AbFile createAbFileFromAbPath(AbPath abPath)
        {
        return new AbFile(new File(abPath.toFileSystemString()));
        }
    

        public static AbFile createAbFileFromRawPath(String filePath)
        {
        return new AbFile(new File(filePath));
        }
    

        public this(File file)
        {
        this.file = file;
        }
    

        public virtual File getFile()
        {
        return this.file;
        }
    

        public virtual String getName()
        {
        return this.file.getName();
        }
    

        public virtual String getParent()
        {
        return this.file.getParent();
        }
    

        public virtual Object getParentFile()
        {
        return this.file.getParentFile();
        }
    

        public virtual String getPath()
        {
        return this.file.getPath();
        }
    

        public virtual bool isAbsolute()
        {
        return this.file.isAbsolute();
        }
    

        public virtual String getAbsolutePath()
        {
        return this.file.getAbsolutePath();
        }
    

        public virtual Object getAbsoluteFile()
        {
        return this.file.getAbsoluteFile();
        }
    

        public virtual String getCanonicalPath()
        {
        return this.file.getCanonicalPath();
        }
    

        public virtual Object getCanonicalFile()
        {
        return this.file.getCanonicalFile();
        }
    

        public virtual URI toURI()
        {
        return this.file.toURI();
        }
    

        public virtual bool canRead()
        {
        return this.file.canRead();
        }
    

        public virtual bool canWrite()
        {
        return this.file.canWrite();
        }
    

        public virtual bool exists()
        {
        return this.file.exists();
        }
    

        public virtual bool isDirectory()
        {
        return this.file.isDirectory();
        }
    

        public virtual bool isFile()
        {
        return this.file.isFile();
        }
    

        public virtual bool isHidden()
        {
        return this.file.isHidden();
        }
    

        public virtual int64 lastModified()
        {
        return this.file.lastModified();
        }
    

        public virtual int64 length()
        {
        return this.file.length();
        }
    

        public virtual bool createNewFile()
        {
        return this.file.createNewFile();
        }
    

        public virtual bool delete_()
        {
        return this.file.delete_();
        }
    

        public virtual void deleteOnExit()
        {
        this.file.deleteOnExit();
        }
    

        public virtual String[] list()
        {
        return this.file.list();
        }
    

        public virtual String[] listWithFilter(FilenameFilter filter)
        {
        return this.file.list(filter);
        }
    

        public virtual Object[] listFiles()
        {
        return ((Object[])(Object)(this.file.listFiles()));
        }
    

        public virtual Object[] listFilesFileNameFilter(FilenameFilter filter)
        {
        return ((Object[])(Object)(this.file.listFiles(filter)));
        }
    

        public virtual Object[] listFilesFileFilter(FileFilter filter)
        {
        return ((Object[])(Object)(this.file.listFiles(filter)));
        }
    

        public virtual bool mkdir()
        {
        return this.file.mkdir();
        }
    

        public virtual bool mkdirs()
        {
        return this.file.mkdirs();
        }
    

        public virtual bool renameTo(AbFile dest)
        {
        return this.file.renameTo(dest.getFile());
        }
    

        public virtual bool setLastModified(int64 time)
        {
        return this.file.setLastModified(time);
        }
    

        public virtual bool setReadOnly()
        {
        return this.file.setReadOnly();
        }
    

        public virtual bool setWritable(bool writable, bool ownerOnly)
        {
        return this.file.setExecutable(writable, ownerOnly);
        }
    

        public virtual bool setWritable(bool writable)
        {
        return this.file.setWritable(writable);
        }
    

        public virtual bool setReadable(bool readable, bool ownerOnly)
        {
        return this.file.setReadable(readable, ownerOnly);
        }
    

        public virtual bool setReadable(bool readable)
        {
        return this.file.setReadable(readable);
        }
    

        public virtual bool setExecutable(bool executable, bool ownerOnly)
        {
        return this.file.setExecutable(executable, ownerOnly);
        }
    

        public virtual bool setExecutable(bool executable)
        {
        return this.file.setExecutable(executable);
        }
    

        public virtual bool canExecute()
        {
        return this.file.canExecute();
        }
    

        public virtual int64 getTotalSpace()
        {
        return this.file.getTotalSpace();
        }
    

        public virtual int64 getFreeSpace()
        {
        return this.file.getFreeSpace();
        }
    

        public virtual int64 getUsableSpace()
        {
        return this.file.getUsableSpace();
        }
    

        public virtual int32 compareTo(File pathname)
        {
        return this.file.compareTo(pathname);
        }
    

        public override bool equals(Object obj)
        {
        return TsUtil.getInstance().equalsNotstring(this.file, obj);
        }
    

        public override int32 hashCode()
        {
        return JR.hashCode(this.file);
        }
    

        public override String toString()
        {
        return JR.toString(this.file);
        }
    }
}

