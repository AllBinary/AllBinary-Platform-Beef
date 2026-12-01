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

    public class LicenseServerInitFileUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public OutputStream NULL_OUTPUT_STREAM;

        public this()
        {
            this.jfields_LicenseServerInitFileUtil();
        }

        public void jfields_LicenseServerInitFileUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.NULL_OUTPUT_STREAM = SimpleFileUtil.nullOutputStream();
        }
    

        public void init()
        {
        {
            String filePath = LicenseInitInfoUtil.getInstance().INITFILENAME;
            LicenseInitInfoUtil.getInstance().setFilePath(StringUtil.getInstance().EMPTY_STRING);
            if (FileFactory.getInstance().isFile(filePath))
            {
                this.logUtil.putF("Using Existing License File", this, this.commonStrings.INIT);
            }
            else
            {
                this.write();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
        }
        }
    

        public void write()
        {
        OutputStream fileOutputStream = this.NULL_OUTPUT_STREAM;
        {
            defer
            {
            StreamUtil.getInstance().close(fileOutputStream);
            }
            ResourceUtil resourceUtil = ResourceUtil.getInstance();
            String filePath = LicenseInitInfoUtil.getInstance().INITFILENAME;
            InputStream inputStream = resourceUtil.getResourceAsStream(filePath);
            this.logUtil.putF("Writing Default License File", this, this.commonStrings.INIT);
            FileStreamFactory fileStreamFactory = FileStreamFactory.getInstance();
            fileOutputStream = fileStreamFactory.getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, filePath);
            int32 b = 0;
            int32 index = 0;
            while (true)
            {
                b = inputStream.read();
                if (b == (-1))
                {
                    break;
                }
                fileOutputStream.write(b);
                index++;
            }
            this.logUtil.putF(JR.cat("Wrote Bytes: ", JR.str(index)), this, this.commonStrings.INIT);
            fileOutputStream.flush();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
        }
        }
    }
}

