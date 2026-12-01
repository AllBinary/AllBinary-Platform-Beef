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

    public class Directory
    {
        public static Directory instance;

        static this()
        {
            Directory.instance = new Directory();
        }
    

        public static Directory getInstance()
        {
        return Directory.instance;
        }
    

        public this()
        {
        }
    

        public virtual bool create(AbPath directoryAbPath)
        {
        return this.create(directoryAbPath.toFileSystemString());
        }
    

        public virtual void remove(AbPath existingDirectoryAbPath)
        {
        this.remove(existingDirectoryAbPath.toFileSystemString());
        }
    

        public bool create(String directory)
        {
        {
            AbFile directoryFile = FileFactory.getInstance().getInstance(directory);
            if (!(directoryFile.isDirectory()))
            {
                PreLogUtil.put(JR.cat("Creating Directories: ", JR.str(directory)), this, "create");
                if (!(directoryFile.mkdirs()))
                {
                    return false;
                }
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putOE(JR.cat("Error Creating Directories: ", JR.str(directory)), this, "create", e);
            return false;
        }
        }
    

        public void remove(String existingDirectory)
        {
        AbFile existingDirectoryFile = FileFactory.getInstance().getInstance(existingDirectory);
        if (existingDirectoryFile.isDirectory())
        {
            if (((int32)existingDirectoryFile.list().Count) > 0)
            {
                { JR.Throw(new JException(JR.cat(JR.cat("Did not remove category: ", JR.str(existingDirectory)), " because files exist"))); return; }
            }
            else if (existingDirectoryFile.delete_())
            {
                PreLogUtil.put(JR.cat("Successfully Removed: ", JR.str(existingDirectory)), "Directory", "remove");
            }
        }
        else
        {
            { JR.Throw(new JException(JR.cat("Category Directory Is Missing:", JR.str(existingDirectory)))); return; }
        }
        }
    

        public virtual BasicArrayList search(FileFilter fileFilter, AbFile file)
        {
        return this.search(fileFilter, file, false);
        }
    

        public virtual BasicArrayList search(FileFilter fileFilter, AbFile file, bool isRecursiveSearch)
        {
        BasicArrayList fileList = new BasicArrayListD();
        BasicArrayList recursiveFileList = null;
        if (file.isDirectory())
        {
            Object[] fileArray = file.listFilesFileFilter(fileFilter);
            if (fileArray == null)
            {
                return fileList;
            }
            AbFile[] files = FileWrapperUtil.wrapFiles(fileArray);
            if (files == null)
            {
                return fileList;
            }
            int32 size = ((int32)files.Count);
            for (int32 index = 0; index < size; index++)
            {
                fileList.add(files[index]);
                if (isRecursiveSearch)
                {
                    recursiveFileList = this.search(fileFilter, files[index], isRecursiveSearch);
                    fileList.addAllList(recursiveFileList);
                }
            }
        }
        return fileList;
        }
    

        public virtual BasicArrayList search(AbFile file)
        {
        return this.search(file, false);
        }
    

        public virtual BasicArrayList search(AbFile file, bool isRecursiveSearch)
        {
        BasicArrayList fileList = new BasicArrayListD();
        BasicArrayList recursiveFileList = null;
        if (file.isDirectory())
        {
            Object[] fileArray = file.listFiles();
            if (fileArray == null)
            {
                return fileList;
            }
            AbFile[] files = FileWrapperUtil.wrapFiles(fileArray);
            if (files == null)
            {
                return fileList;
            }
            for (int32 index = 0; index < ((int32)files.Count); index++)
            {
                fileList.add(files[index]);
                if (isRecursiveSearch)
                {
                    recursiveFileList = this.search(files[index], isRecursiveSearch);
                    fileList.addAllList(recursiveFileList);
                }
            }
        }
        return fileList;
        }
    

        public virtual BasicArrayList search(String searchValue, AbFile file)
        {
        return this.search(searchValue, file, false);
        }
    

        public virtual BasicArrayList search(String searchValue, AbFile file, bool isRecursiveSearch)
        {
        BasicArrayList fileList = new BasicArrayListD();
        BasicArrayList recursiveFileList = null;
        if (file.isDirectory())
        {
            Object[] fileArray = file.listFiles();
            if (fileArray == null)
            {
                return fileList;
            }
            AbFile[] files = FileWrapperUtil.wrapFiles(fileArray);
            if (files == null)
            {
                return fileList;
            }
            for (int32 index = 0; index < ((int32)files.Count); index++)
            {
                if (JString.indexOf(files[index].getPath(), searchValue) >= 0)
                {
                    fileList.add(files[index]);
                }
                if (isRecursiveSearch)
                {
                    recursiveFileList = this.search(searchValue, files[index], isRecursiveSearch);
                    fileList.addAllList(recursiveFileList);
                }
            }
        }
        return fileList;
        }
    

        public virtual BasicArrayList search(int32 level, AbFile file)
        {
        return this.search(level, file, false);
        }
    

        public virtual BasicArrayList search(int32 level, AbFile file, bool isRecursiveSearch)
        {
        BasicArrayList fileList = new BasicArrayListD();
        BasicArrayList recursiveFileList = null;
        if (file.isDirectory())
        {
            Object[] fileArray = file.listFiles();
            if (fileArray == null)
            {
                return fileList;
            }
            AbFile[] files = FileWrapperUtil.wrapFiles(fileArray);
            if (files == null)
            {
                return fileList;
            }
            for (int32 index = 0; index < ((int32)files.Count); index++)
            {
                fileList.add(files[index]);
                if (level <= 0)
                {
                    return fileList;
                }
                recursiveFileList = this.search(level - 1, files[index], isRecursiveSearch);
                fileList.addAllList(recursiveFileList);
            }
        }
        return fileList;
        }
    }
}

