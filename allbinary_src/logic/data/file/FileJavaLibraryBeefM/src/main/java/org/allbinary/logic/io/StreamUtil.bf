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

    public class StreamUtil
    {
        public LogUtil logUtil;
        public static StreamUtil instance;

        static this()
        {
            StreamUtil.instance = new StreamUtil();
        }

        public void jfields_StreamUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static StreamUtil getInstance()
        {
        return StreamUtil.instance;
        }
    

        public this()
        {
            this.jfields_StreamUtil();
        }
    

        public virtual OutputStream get(InputStream inputStream, OutputStream outputStream, int8[] buffer)
        {
        int32 len = 0;
        while (true)
        {
            len = inputStream.read(buffer, 0, ((int32)buffer.Count));
            if (len != (-1))
            {
            }
            else
            {
                break;
            }
            outputStream.write(buffer, 0, len);
        }
        return outputStream;
        }
    

        public virtual int8[] getByteArray(InputStream inputStream, ByteArrayOutputStream outputStream2, int8[] byteArray)
        {
        ByteArrayOutputStream outputStream = outputStream2;
        {
            defer
            {
            this.close(outputStream);
            }
            this.get(inputStream, outputStream, byteArray);
            return outputStream.toByteArray();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual bool close(Closeable closeable)
        {
        {
            if (closeable != null)
            {
                closeable.close();
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CLOSE, e);
            return false;
        }
        }
    }
}

