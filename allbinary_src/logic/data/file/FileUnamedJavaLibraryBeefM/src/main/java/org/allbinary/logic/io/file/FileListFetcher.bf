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

    public class FileListFetcher
    {
        public SubDirectory subDirectory;
        public static FileListFetcher instance;

        static this()
        {
            FileListFetcher.instance = new FileListFetcher();
        }

        public this()
        {
            this.jfields_FileListFetcher();
        }

        public void jfields_FileListFetcher()
        {
            this.subDirectory = SubDirectory.getInstance();
        }
    

        public static FileListFetcher getInstance()
        {
        return FileListFetcher.instance;
        }
    

        public virtual BasicArrayList getFiles(String path)
        {
        {
            BasicArrayList files = this.subDirectory.search(AbFile.createAbFile(path));
            return files;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            e.printStackTrace();
            JSystem.out_.println(JR.cat(JR.cat(JR.cat("Error: ", JR.str(e)), "\nMsg: "), JR.str(e.getMessage())));
        }
        return null;
        }
    

        public virtual BasicArrayList getFiles(String path, String[] includeExtensions)
        {
        {
            BasicArrayList includeExtensionBasicArrayList = new BasicArrayListD();
            int32 size = ((int32)includeExtensions.Count);
            for (int32 index = 0; index < size; index++)
            {
                includeExtensionBasicArrayList.add(includeExtensions[index]);
            }
            VisitorFileFilter visitorFileFilter = new VisitorFileFilter(new DirectoryOrIncludeFileExtensionBooleanFileVisitor(includeExtensionBasicArrayList));
            BasicArrayList files = this.subDirectory.search(visitorFileFilter, AbFile.createAbFile(path));
            return files;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            e.printStackTrace();
            JSystem.out_.println(JR.cat(JR.cat(JR.cat("Error: ", JR.str(e)), "\nMsg: "), JR.str(e.getMessage())));
        }
        return null;
        }
    

        public virtual BasicArrayList getFiles(String path, String includeExtension)
        {
        {
            BasicArrayList includeExtensionBasicArrayList = new BasicArrayListD();
            includeExtensionBasicArrayList.add(includeExtension);
            VisitorFileFilter visitorFileFilter = new VisitorFileFilter(new DirectoryOrIncludeFileExtensionBooleanFileVisitor(includeExtensionBasicArrayList));
            BasicArrayList files = this.subDirectory.search(visitorFileFilter, AbFile.createAbFile(path));
            return files;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            e.printStackTrace();
            JSystem.out_.println(JR.cat(JR.cat(JR.cat("Error: ", JR.str(e)), "\nMsg: "), JR.str(e.getMessage())));
        }
        return null;
        }
    

        public virtual BasicArrayList getFiles(String path, String pathIncludes, String includeExtension)
        {
        {
            BasicArrayList includeExtensionBasicArrayList = new BasicArrayListD();
            includeExtensionBasicArrayList.add(includeExtension);
            VisitorFileFilter visitorFileFilter = new VisitorFileFilter(new DirectoryOrIncludeFileExtensionBooleanFileVisitor(includeExtensionBasicArrayList, pathIncludes));
            BasicArrayList files = this.subDirectory.search(visitorFileFilter, AbFile.createAbFile(path));
            return files;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            e.printStackTrace();
            JSystem.out_.println(JR.cat(JR.cat(JR.cat("Error: ", JR.str(e)), "\nMsg: "), JR.str(e.getMessage())));
        }
        return null;
        }
    

        public virtual BasicArrayList getTrackedFiles(String path, String[] includeExtensions)
        {
        {
            BasicArrayList includeExtensionBasicArrayList = new BasicArrayListD();
            int32 size = ((int32)includeExtensions.Count);
            for (int32 index = 0; index < size; index++)
            {
                includeExtensionBasicArrayList.add(includeExtensions[index]);
            }
            VisitorFileFilter visitorFileFilter = new VisitorFileFilter(new DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(includeExtensionBasicArrayList));
            BasicArrayList files = this.subDirectory.search(visitorFileFilter, AbFile.createAbFile(path));
            return files;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            e.printStackTrace();
            JSystem.out_.println(JR.cat(JR.cat(JR.cat("Error: ", JR.str(e)), "\nMsg: "), JR.str(e.getMessage())));
        }
        return null;
        }
    

        public virtual BasicArrayList getTrackedFiles(String path, String includeExtension)
        {
        {
            BasicArrayList includeExtensionBasicArrayList = new BasicArrayListD();
            includeExtensionBasicArrayList.add(includeExtension);
            VisitorFileFilter visitorFileFilter = new VisitorFileFilter(new DirectoryOrIncludeFileExtensionAndTrackedBooleanFileVisitor(includeExtensionBasicArrayList));
            BasicArrayList files = this.subDirectory.search(visitorFileFilter, AbFile.createAbFile(path));
            return files;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            e.printStackTrace();
            JSystem.out_.println(JR.cat(JR.cat(JR.cat("Error: ", JR.str(e)), "\nMsg: "), JR.str(e.getMessage())));
        }
        return null;
        }
    

        public virtual BasicArrayList getDirectories(String path)
        {
        {
            VisitorFileFilter visitorFileFilter = new VisitorFileFilter(new DirectoryBooleanFileVisitor());
            BasicArrayList files = this.subDirectory.search(visitorFileFilter, AbFile.createAbFile(path));
            return files;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            e.printStackTrace();
            JSystem.out_.println(JR.cat(JR.cat(JR.cat("Error: ", JR.str(e)), "\nMsg: "), JR.str(e.getMessage())));
        }
        return null;
        }
    }
}

