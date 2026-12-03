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

    public class FileLockUtil
    {
        public LogUtil logUtil;
        public static FileLockUtil instance;

        static this()
        {
            FileLockUtil.instance = new FileLockUtil();
        }

        public void jfields_FileLockUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static FileLockUtil getInstance()
        {
        return FileLockUtil.instance;
        }
    

        public this()
        {
            this.jfields_FileLockUtil();
        }
    

        public virtual BasicArrayList getAll(BasicArrayList vector, bool isReturnOnFailure)
        {
        BasicArrayList fileLockVector = new BasicArrayListD();
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            AbFile file = ((AbFile)(Object)(vector.get(index)));
            FileLock fileLock = this.getLock(file);
            if (fileLock != null)
            {
                this.logUtil.putF(JR.cat("File Lock Obtained: ", JR.str(file.getAbsolutePath())), this, "getAll");
                fileLockVector.add(fileLock);
            }
            else if (isReturnOnFailure)
            {
                this.logUtil.putF(JR.cat("Total Locks Obtained: ", JR.str(fileLockVector.size())), this, "getAll");
                return fileLockVector;
            }
        }
        this.logUtil.putF(JR.cat("Total Locks Obtained: ", JR.str(fileLockVector.size())), this, "getAll");
        return fileLockVector;
        }
    

        public virtual BasicArrayList getAllPossible(BasicArrayList vector)
        {
        return this.getAll(vector, false);
        }
    

        public virtual BasicArrayList getAllOrNone(BasicArrayList vector)
        {
        BasicArrayList fileLockVector = this.getAll(vector, true);
        if (vector.size() != fileLockVector.size())
        {
            return new BasicArrayListD();
        }
        else
        {
            return fileLockVector;
        }
        }
    

        public virtual FileLock getLock(AbFile file)
        {
        {
            defer
            {
            }
            return this.getLock(AbFileOutputStream.createFromAbFileAppend(file, true));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Exception returns null", this, "getLock", e);
            return null;
        }
        }
    

        public virtual FileLock getLock(AbFileOutputStream fileOutputStream)
        {
        {
            defer
            {
            this.logUtil.putF("Finally - Closing FileOutputStream", this, "getLock");
            StreamUtil.getInstance().close(fileOutputStream);
            }
            FileLock fileLock = this.getLock(fileOutputStream.getChannel());
            return fileLock;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Exception returns null", this, "getLock", e);
            return null;
        }
        }
    

        public virtual FileLock getLock(FileChannel fileChannel)
        {
        {
            defer
            {
            this.logUtil.putF("Finally - Closing FileChannel", this, "getLock");
            fileChannel.close();
            }
            FileLock fileLock = fileChannel.tryLock();
            return fileLock;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put("Exception returns null", this, "getLock", e);
            return null;
        }
        }
    }
}

