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
        public Context context;
        public static FileFactory SINGLETON;

        static this()
        {
            FileFactory.SINGLETON = new FileFactory(ResourceUtil.getInstance().getContext());
        }
    

        public this(Context context)
        {
        this.context = context;
        }
    

        public static FileFactory getInstance()
        {
        return FileFactory.SINGLETON;
        }
    

        public virtual bool isFile(String path)
        {
        {
            this.context.openFileInput(path);
            return true;
        }
        if (JR.jcatching)
        {
            JFileNotFoundException e = (JFileNotFoundException)(JR.jcaught);
            return false;
        }
        }
    

        public virtual Context getContext()
        {
        return this.context;
        }
    

        public virtual AbFile getFile(String filePath)
        {
        return AbFile.createAbFileFromRawPath(filePath);
        }
    

        public virtual AbFile getInstance(AbFile file, String childFilePath)
        {
        return AbFile.createAbFileWithChild(file, childFilePath);
        }
    }
}

