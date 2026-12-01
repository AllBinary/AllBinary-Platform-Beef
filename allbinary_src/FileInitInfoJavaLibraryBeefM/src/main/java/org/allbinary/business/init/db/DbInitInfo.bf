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

    public class DbInitInfo : DbConnectionInfo
    {
        public CommonStrings commonStrings;
        public Directory directory;
        public HttpData httpData;
        public String GET_URL;
        public String PACKAGE;
        public String initFileName;
        public bool hasRead;

        public void jfields_DbInitInfo()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.directory = Directory.getInstance();
            this.httpData = HttpData.getInstance();
            this.GET_URL = "getUrl";
            this.PACKAGE = FREEBLISKET_PATH_GLOBALS.getInstance().DBINITPATH;
            this.hasRead = false;
        }
    

        public this(String initFileName, bool read) : base()
        {
            this.jfields_DbInitInfo();
        
        this.initFileName = initFileName;
        if (read)
        {
            this.updateIfNeeded();
        }
        else
        {
            this.setHasRead(true);
        }
        }
    

        public override String getUrl()
        {
        String url = base.getUrl();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER))
        {
            PreLogUtil.put(JR.cat(JR.str(this.httpData.URL_LABEL), JR.str(url)), this, this.GET_URL);
        }
        return url;
        }
    

        public virtual void write()
        {
        AbPath PATH = new AbPath(JR.cat(JR.str(URLGLOBALS.getWebappPath()), JR.str(this.PACKAGE)), StringUtil.getInstance().EMPTY_STRING);
        this.directory.create(PATH);
        AbPath FILEABPATH = new AbPath(JR.cat(JR.str(URLGLOBALS.getWebappPath()), JR.str(this.PACKAGE)), this.initFileName);
        {
            AbFile newFile = AbFile.createAbFileFromAbPath(FILEABPATH);
            newFile.createNewFile();
            AbDataOutputStream dataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(newFile);
            {
                defer
                {
                StreamUtil.getInstance().close(dataOutputStream);
                }
                int8[] cryptedJdbcDriver = new WeakCrypt(1).encrypt(this.getJdbcDriver()).getBytes();
                int8[] cryptedName = new WeakCrypt(2).encrypt(this.getName()).getBytes();
                int8[] cryptedUserName = new WeakCrypt(3).encrypt(this.getUserName()).getBytes();
                int8[] cryptedPassword = new WeakCrypt(4).encrypt(this.getPassword()).getBytes();
                int8[] cryptedSchema = new WeakCrypt(5).encrypt(this.getSchema()).getBytes();
                int8[] cryptedServer = new WeakCrypt(6).encrypt(this.getServer()).getBytes();
                int8[] cryptedPort = new WeakCrypt(7).encrypt(this.getPort()).getBytes();
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedJdbcDriver));
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedName));
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedUserName));
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedPassword));
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedSchema));
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedServer));
                dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedPort));
                this.hasRead = false;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                PreLogUtil.putOE(JR.cat("Failed Write: ", JR.str(JR.toString(FILEABPATH))), this, "write", e);
            }
        }
        }
    

        public void load()
        {
        AbPath FILEABPATH = new AbPath(JR.cat(JR.str(URLGLOBALS.getWebappPath()), JR.str(this.PACKAGE)), this.initFileName);
        {
            AbFile file = AbFile.createAbFileFromAbPath(FILEABPATH);
            if (file.isFile())
            {
                AbFileInputStream iFile = AbFileInputStream.createFromAbFile(file);
                AbDataInputStream iData = new AbDataInputStream(iFile);
                {
                    defer
                    {
                    StreamUtil.getInstance().close(iData);
                    }
                    String decryptedJdbcDriver = JString.newString(DatabaseEncoder.decode(iData.readUTF()));
                    String decryptedName = JString.newString(DatabaseEncoder.decode(iData.readUTF()));
                    String decryptedUserName = JString.newString(DatabaseEncoder.decode(iData.readUTF()));
                    String decryptedPassword = JString.newString(DatabaseEncoder.decode(iData.readUTF()));
                    String decryptedSchema = JString.newString(DatabaseEncoder.decode(iData.readUTF()));
                    String decryptedServer = JString.newString(DatabaseEncoder.decode(iData.readUTF()));
                    String decryptedPort = JString.newString(DatabaseEncoder.decode(iData.readUTF()));
                    this.setJdbcDriver(new WeakCrypt(1).decrypt(decryptedJdbcDriver));
                    this.setName(new WeakCrypt(2).decrypt(decryptedName));
                    this.setUserName(new WeakCrypt(3).decrypt(decryptedUserName));
                    this.setPassword(new WeakCrypt(4).decrypt(decryptedPassword));
                    this.setSchema(new WeakCrypt(5).decrypt(decryptedSchema));
                    this.setServer(new WeakCrypt(6).decrypt(decryptedServer));
                    this.setPort(new WeakCrypt(7).decrypt(decryptedPort));
                    StringUtil stringUtil = StringUtil.getInstance();
                }
            }
            else
            {
                this.hasRead = false;
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER))
                {
                    PreLogUtil.put(JR.cat("Not a File - Failed Loading: ", JR.str(JR.toString(FILEABPATH))), this, this.commonStrings.LOAD);
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                PreLogUtil.putOE(JR.cat("Failed Loading: ", JR.str(JR.toString(FILEABPATH))), this, this.commonStrings.LOAD, e);
            }
        }
        }
    

        public virtual void setHasRead(bool value)
        {
        this.hasRead = value;
        }
    

        public void updateIfNeeded()
        {
        {
            if (!(this.hasRead))
            {
                this.hasRead = true;
                this.load();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                PreLogUtil.putOE(this.commonStrings.EXCEPTION, this, "updateIfNeeded", e);
            }
        }
        }
    

        public override String getName()
        {
        this.updateIfNeeded();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER))
        {
            PreLogUtil.put(JR.cat("Name: ", JR.str(base.getName())), this, "getName");
        }
        return base.getName();
        }
    

        public override String getUserName()
        {
        this.updateIfNeeded();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER))
        {
            PreLogUtil.put(JR.cat("Name: ", JR.str(base.getUserName())), this, "getUserName");
        }
        return base.getUserName();
        }
    

        public override String getPassword()
        {
        this.updateIfNeeded();
        return base.getPassword();
        }
    

        public override String getSchema()
        {
        this.updateIfNeeded();
        return base.getSchema();
        }
    

        public override String getServer()
        {
        this.updateIfNeeded();
        return base.getServer();
        }
    

        public override String getPort()
        {
        this.updateIfNeeded();
        return base.getPort();
        }
    }
}

