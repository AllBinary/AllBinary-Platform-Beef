// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2026 AllBinary 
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

    public class AbFileSystem
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public static AbFileSystem instance;

        static this()
        {
            AbFileSystem.instance = new AbFileSystem();
        }

        public this()
        {
            this.jfields_AbFileSystem();
        }

        public void jfields_AbFileSystem()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static AbFileSystem getInstance()
        {
        return AbFileSystem.instance;
        }
    

        public virtual bool isDirectoryOrFile(String path)
        {
        File file = new File(path);
        return file.isDirectory() || file.isFile();
        }
    

        public virtual bool isDirectory(String path)
        {
        return new File(path).isDirectory();
        }
    

        public virtual String[] getFilesAsStringArrayForPath(String currentDirPath)
        {
        File file = new File(currentDirPath);
        if (file.exists())
        {
            return file.list();
        }
        else
        {
            return StringUtil.getInstance().getArrayInstance();
        }
        }
    

        public virtual String readAsString(String fileName)
        {
        int8[] bytes = new int8[1000000];
        return this.readAsString(fileName, bytes);
        }
    

        public virtual String readAsString(String fileName, int8[] bytes)
        {
        Object closeable = NullUtil.getInstance().NULL_OBJECT;
        {
            defer
            {
            this.close(closeable);
            }
            InputStream idFile = new FileInputStream(fileName);
            closeable = idFile;
            int32 size = idFile.read(bytes);
            if (size > 0)
            {
                return JString.newString(bytes, 0, size);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "readAsString", e);
        }
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public virtual bool close(Object closeable)
        {
        {
            if (closeable != null)
            {
                InputStream inputStream = (((InputStream)(Object)(closeable)));
                inputStream.close();
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e);
            return false;
        }
        }
    

        public static void main(String[] args)
        {
        bool isDirectory = AbFileSystem.getInstance().isDirectory("c:");
        JSystem.out_.println(JR.cat("isDirectory: ", JR.str(isDirectory)));
        }
    }
}

