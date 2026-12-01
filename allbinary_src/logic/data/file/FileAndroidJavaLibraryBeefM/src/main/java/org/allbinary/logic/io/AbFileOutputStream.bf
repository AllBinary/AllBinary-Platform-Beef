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

    public class AbFileOutputStream : OutputStream
    {
        public FileOutputStream fileOutputStream;
    

        public static AbFileOutputStream createFromAbFile(AbFile file)
        {
        return new AbFileOutputStream(new FileOutputStream(AbFileNativeUtil.get(file)));
        }
    

        public static AbFileOutputStream createFromAbFileAppend(AbFile file, bool append_)
        {
        return new AbFileOutputStream(new FileOutputStream(file.getPath()));
        }
    

        public static AbFileOutputStream createFromFilePath(String name)
        {
        return new AbFileOutputStream(new FileOutputStream(name));
        }
    

        public static AbFileOutputStream createFromFilePathAppend(String name, bool append_)
        {
        return new AbFileOutputStream(new FileOutputStream(name));
        }
    

        public this(FileOutputStream fileOutputStream)
        {
        this.fileOutputStream = fileOutputStream;
        }
    

        public override void close()
        {
        this.fileOutputStream.close();
        }
    

        public virtual FileChannel getChannel()
        {
        return this.fileOutputStream.getChannel();
        }
    

        public override void write(int8[] buffer)
        {
        this.fileOutputStream.write(buffer);
        }
    

        public override void write(int8[] buffer, int32 offset, int32 count)
        {
        this.fileOutputStream.write(buffer, offset, count);
        }
    

        public override void write(int32 b)
        {
        this.fileOutputStream.write(b);
        }
    }
}

