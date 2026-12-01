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

    public class UniqueIdGenerator : IdGeneratorInterface
    {
        public LogUtil logUtil;
        public AbFile newFile;
        public int64 id;
        public const String EXT = ".unq";

        public void jfields_UniqueIdGenerator()
        {
            this.logUtil = LogUtil.getInstance();
            this.id = 0;
        }
    

        public this()
        {
            this.jfields_UniqueIdGenerator();
        }
    

        public virtual void initialize(int32 value)
        {
        {
            this.newFile.createNewFile();
            AbDataOutputStream idData = DataOutputStreamFactory.getInstance().getInstanceForAbFile(this.newFile);
            idData.writeLong(value);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "initialize", e);
            }
        }
        }
    

        public virtual void setFile(String filePathName, String name)
        {
        this.newFile = AbFile.createAbFile(filePathName);
        }
    

        public virtual String getNext()
        {
        AbDataInputStream idData = null;
        AbDataOutputStream idOutData = null;
        {
            defer
            {
            StreamUtil.getInstance().close(idData);
            StreamUtil.getInstance().close(idOutData);
            }
            AbFileInputStream idFile = AbFileInputStream.createFromAbFile(this.newFile);
            idData = new AbDataInputStream(idFile);
            this.id = idData.readLong();
            AbFileOutputStream idOutFile = AbFileOutputStream.createFromAbFile(this.newFile);
            idOutData = new AbDataOutputStream(idOutFile);
            idOutData.writeLong(this.id + 1);
            Object idLong = JR.boxLong(this.id);
            return JR.toString(idLong);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().IDLOGGING))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "getNext", e);
            }
            return "Error";
        }
        }
    }
}

