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
        public Object context;
        public static Object SINGLETON;

        static this()
        {
            FileStreamFactory.SINGLETON = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public static FileStreamFactory getInstance()
        {
        if (JR.same(FileStreamFactory.SINGLETON, NullUtil.getInstance().NULL_OBJECT))
        {
            FileStreamFactory.SINGLETON = new FileStreamFactory(ResourceUtil.getInstance().getContext());
        }
        return ((FileStreamFactory)(Object)(FileStreamFactory.SINGLETON));
        }
    

        public this(Context context)
        {
        this.context = context;
        }
    

        public virtual AbFileInputStream getFileInputStreamInstance(String path, String fileName)
        {
        return new AbFileInputStream(this.getContext().openFileInput(fileName));
        }
    

        public virtual AbFileOutputStream getFileOutputStreamInstance(String path, String fileName)
        {
        Context context = this.getContext();
        context.deleteFile(fileName);
        return new AbFileOutputStream(context.openFileOutput(fileName, 0));
        }
    

        public virtual void delete_(String path, String fileName)
        {
        this.getContext().deleteFile(fileName);
        }
    

        public Context getContext()
        {
        return ((Context)(Object)(this.context));
        }
    }
}

