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

    public class RegistrationConfiguration
    {
        public LogUtil logUtil;
        public String registrationCode;
        public String NAME;
        public String FILE;
        public static RegistrationConfiguration SINGLETON;

        static this()
        {
            RegistrationConfiguration.SINGLETON = new RegistrationConfiguration();
        }

        public void jfields_RegistrationConfiguration()
        {
            this.logUtil = LogUtil.getInstance();
            this.registrationCode = "No Registration Code";
            this.NAME = "registrationid";
            this.FILE = "Registration.dat";
        }
    

        public this()
        {
            this.jfields_RegistrationConfiguration();
        {
            if (FileFactory.getInstance().isFile(this.FILE))
            {
                this.read();
            }
            else
            {
                this.write();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
        }
        }
    

        public static RegistrationConfiguration getInstance()
        {
        return RegistrationConfiguration.SINGLETON;
        }
    

        public void read()
        {
        FileStreamFactory fileInputStreamFactory = FileStreamFactory.getInstance();
        InputStream fileInputStream = fileInputStreamFactory.getFileInputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE);
        DataInputStream dataInputStream = new DataInputStream(fileInputStream);
        this.setRegistrationCode(dataInputStream.readUTF());
        PreLogUtil.put(JR.toString(new StringMaker().append_("Read Configuration: ").append_(JR.toString(this))), this, "read");
        }
    

        public virtual void write()
        {
        AbDataOutputStream dataOutputStream = null;
        {
            defer
            {
            StreamUtil.getInstance().close(dataOutputStream);
            }
            this.logUtil.putF(JR.toString(new StringMaker().append_("Write Configuration: ").append_(JR.toString(this))), this, "write");
            FileStreamFactory fileInputStreamFactory = FileStreamFactory.getInstance();
            OutputStream fileOutputStream = fileInputStreamFactory.getFileOutputStreamInstance(StringUtil.getInstance().EMPTY_STRING, this.FILE);
            dataOutputStream = new AbDataOutputStream(fileOutputStream);
            dataOutputStream.writeUTF(this.getRegistrationCode());
            dataOutputStream.flush();
        }
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_("Registration Code: ").append_(this.getRegistrationCode()));
        }
    

        public virtual void setRegistrationCode(String registrationCode)
        {
        this.registrationCode = registrationCode;
        }
    

        public virtual String getRegistrationCode()
        {
        return this.registrationCode;
        }
    }
}

