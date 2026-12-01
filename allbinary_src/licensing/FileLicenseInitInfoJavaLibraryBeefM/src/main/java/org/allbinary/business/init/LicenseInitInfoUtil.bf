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

    public class LicenseInitInfoUtil
    {
        public LogUtil logUtil;
        public StringUtil stringUtil;
        public String INITFILENAME;
        public String ABOUT;
        public String PRIVACY_POLICY;
        public String filePath;
        public static LicenseInitInfoUtil instance;

        static this()
        {
            LicenseInitInfoUtil.instance = new LicenseInitInfoUtil();
        }

        public this()
        {
            this.jfields_LicenseInitInfoUtil();
        }

        public void jfields_LicenseInitInfoUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.stringUtil = StringUtil.getInstance();
            this.INITFILENAME = "licenseinitdata.dat";
            this.ABOUT = "about";
            this.PRIVACY_POLICY = "privacy_policy";
            this.filePath = this.stringUtil.EMPTY_STRING;
        }
    

        public static LicenseInitInfoUtil getInstance()
        {
        return LicenseInitInfoUtil.instance;
        }
    

        public virtual void setFilePath(String filePath)
        {
        this.filePath = filePath;
        }
    

        public virtual void write(LicenseInitInfo initData)
        {
        if (JR.sameString(this.filePath, this.stringUtil.EMPTY_STRING))
        {
            this.filePath = JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(PATH_GLOBALS.getInstance().INIT_PATH));
        }
        {
            TsUtil tsUtil = TsUtil.getInstance();
            AbDataOutputStream dataOutputStream = DataOutputStreamFactory.getInstance().getInstance(this.filePath, this.INITFILENAME);
            int8[] licenseIdCrypted = tsUtil.getByteArray(new WeakCrypt(1).encrypt(initData.getLicenseId()));
            dataOutputStream.writeUTF(DatabaseEncoder.encode(licenseIdCrypted));
            int32 numberOfLicenseServers = initData.getNumberOfServers();
            dataOutputStream.writeInt(numberOfLicenseServers);
            int8[] licenseServerCrypted = null;
            for (int32 index = 0; index < numberOfLicenseServers; index++)
            {
                licenseServerCrypted = tsUtil.getByteArray(new WeakCrypt(3).encrypt(initData.getServer(index)));
                dataOutputStream.writeUTF(DatabaseEncoder.encode(licenseServerCrypted));
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(JR.cat("Command Failed: ", JR.str(this.INITFILENAME)), this, "write", e);
            FileStreamFactory.getInstance().delete_(this.filePath, this.INITFILENAME);
            { JR.Throw(e); return; }
        }
        }
    

        public virtual LicenseInitInfo read()
        {
        return this.readAgain(0);
        }
    

        public virtual LicenseInitInfo readAgain(int32 initializeCounter)
        {
        String METHOD_NAME = "readAgain";
        if (JR.sameString(this.filePath, this.stringUtil.EMPTY_STRING))
        {
            this.filePath = JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(PATH_GLOBALS.getInstance().INIT_PATH));
        }
        {
            this.logUtil.putF(JR.cat("LicenseInitInfo File: ", JR.str(this.INITFILENAME)), this, METHOD_NAME);
            FileStreamFactory fileStreamFactory = FileStreamFactory.getInstance();
            AbFileInputStream iFile = fileStreamFactory.getFileInputStreamInstance(this.filePath, this.INITFILENAME);
            if (iFile != null)
            {
                AbDataInputStream iData = new AbDataInputStream(iFile);
                LicenseInitInfo initInfo = new LicenseInitInfo();
                int8[] decodedByteArray = DatabaseEncoder.decode(iData.readUTF());
                String licenseIdDecoded = JString.newString(decodedByteArray);
                initInfo.setLicenseId(new WeakCrypt(1).decrypt(licenseIdDecoded));
                int32 numberOfLicenseServers = iData.readInt();
                String NEXT_FILE = JR.toString(new StringMaker().append_(CommonLabels.getInstance().NEXT).append_(" License Server From File: "));
                String licenseServerDecoded = null;
                for (int32 index = 0; index < numberOfLicenseServers; index++)
                {
                    decodedByteArray = DatabaseEncoder.decode(iData.readUTF());
                    licenseServerDecoded = JString.newString(decodedByteArray);
                    initInfo.setServer(new WeakCrypt(3).decrypt(licenseServerDecoded), index);
                    this.logUtil.putF(JR.cat(JR.str(NEXT_FILE), JR.str(initInfo.getServer(index))), this, METHOD_NAME);
                }
                return initInfo;
            }
            else
            {
                { JR.Throw(new JException(JR.cat("Could Not Load License InitInfo: ", JR.str(this.INITFILENAME)))); return default; }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            {
                this.logUtil.put(JR.cat("Command Failed: ", JR.str(this.INITFILENAME)), this, METHOD_NAME, e);
            }
            if (JR.jcatching)
            {
                JException e2 = (JException)(JR.jcaught);
                this.logUtil.put(JR.cat("LicenseInitInfo Read Retry: ", JR.str(this.INITFILENAME)), this, "readAgain()", e2);
            }
            { JR.Throw(new JException(JR.cat("LicenseInitInfo Read Error: ", JR.str(this.INITFILENAME)))); return default; }
        }
        }
    

        public virtual String getFilePath()
        {
        return this.filePath;
        }
    }
}

