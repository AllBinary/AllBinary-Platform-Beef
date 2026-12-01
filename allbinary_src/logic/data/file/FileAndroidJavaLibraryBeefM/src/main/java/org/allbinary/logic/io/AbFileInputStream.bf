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

    public class AbFileInputStream : InputStream
    {
        public FileInputStream fileInputStream;
    

        public this(FileInputStream fileInputStream)
        {
        this.fileInputStream = fileInputStream;
        }
    

        public override void mark(int32 readlimit)
        {
        this.fileInputStream.mark(readlimit);
        }
    

        public override bool markSupported()
        {
        return this.fileInputStream.markSupported();
        }
    

        public override void reset()
        {
        this.fileInputStream.reset();
        }
    

        public override int32 available()
        {
        return this.fileInputStream.available();
        }
    

        public override void close()
        {
        this.fileInputStream.close();
        }
    

        public virtual FileChannel getChannel()
        {
        return this.fileInputStream.getChannel();
        }
    

        public override int32 read()
        {
        return this.fileInputStream.read();
        }
    

        public override int32 read(int8[] b)
        {
        return this.fileInputStream.read(b);
        }
    

        public override int32 read(int8[] buffer, int32 offset, int32 count)
        {
        return this.fileInputStream.read(buffer, offset, count);
        }
    

        public override int64 skip(int64 n)
        {
        return this.fileInputStream.skip(n);
        }
    }
}

