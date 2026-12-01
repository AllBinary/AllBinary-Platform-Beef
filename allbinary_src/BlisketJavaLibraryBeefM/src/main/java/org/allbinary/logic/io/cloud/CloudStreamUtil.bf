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

    public class CloudStreamUtil
    {
        public LogUtil logUtil;
        public static CloudStreamUtil instance;

        static this()
        {
            CloudStreamUtil.instance = new CloudStreamUtil();
        }

        public this()
        {
            this.jfields_CloudStreamUtil();
        }

        public void jfields_CloudStreamUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static CloudStreamUtil getInstance()
        {
        return CloudStreamUtil.instance;
        }
    

        public virtual InputStream getFile(AbFile file)
        {
        InputStream inputStream = AbFileInputStream.createFromAbFile(file);
        int32 available = inputStream.available();
        if (available > 0)
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Cloud File Bytes: ", JR.str(available)), this, "processRequest()");
            }
        }
        return inputStream;
        }
    

        public virtual InputStream getFileAnyWhere(AbFile file)
        {
        InputStream inputStream = new AbFileLocalInputStream(file);
        int32 available = inputStream.available();
        if (available > 0)
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Local File Bytes: ", JR.str(available)), this, "processRequest()");
            }
        }
        else
        {
            inputStream = AbFileInputStream.createFromAbFile(file);
            available = inputStream.available();
            if (available > 0)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
                {
                    this.logUtil.putF(JR.cat("Cloud File Bytes: ", JR.str(available)), this, "processRequest()");
                }
            }
        }
        return inputStream;
        }
    

        public virtual InputStream getFileLocal(AbFile file)
        {
        InputStream inputStream = new AbFileLocalInputStream(file);
        int32 available = inputStream.available();
        if (available > 0)
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Local File Bytes: ", JR.str(available)), this, "processRequest()");
            }
        }
        return inputStream;
        }
    }
}

