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

    public class InstallerInfo
    {
        public LogUtil logUtil;
        public static InstallerInfo instance;
        public const String INITFILENAME = "installerdata.dat";
        public static String PACKAGE;
        public static String userName;
        public static String password;
        public static bool hasRead;

        static this()
        {
            InstallerInfo.instance = new InstallerInfo();
            InstallerInfo.PACKAGE = PATH_GLOBALS.getInstance().INIT_PATH;
            InstallerInfo.userName = StringUtil.getInstance().EMPTY_STRING;
            InstallerInfo.password = StringUtil.getInstance().EMPTY_STRING;
            InstallerInfo.hasRead = false;
        }

        public void jfields_InstallerInfo()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_InstallerInfo();
        }
    

        public virtual void write()
        {
        AbPath FILEABPATH = new AbPath(JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(InstallerInfo.PACKAGE)), InstallerInfo.INITFILENAME);
        {
            AbFile newFile = AbFile.createAbFileFromAbPath(FILEABPATH);
            newFile.createNewFile();
            AbDataOutputStream dataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(newFile);
            int8[] cryptedUserName = new WeakCrypt(1).encrypt(this.getUserName()).getBytes();
            int8[] cryptedPassword = new WeakCrypt(2).encrypt(this.getPassword()).getBytes();
            dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedUserName));
            dataOutputStream.writeUTF(DatabaseEncoder.encode(cryptedPassword));
            InstallerInfo.hasRead = false;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                this.logUtil.putF("Failed", this, "write");
            }
            { JR.Throw(e); return; }
        }
        }
    

        public void read()
        {
        AbPath FILEABPATH = new AbPath(JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(InstallerInfo.PACKAGE)), InstallerInfo.INITFILENAME);
        {
            AbFile file = AbFile.createAbFileFromAbPath(FILEABPATH);
            if (file.isFile())
            {
                AbFileLocalInputStream iFile = new AbFileLocalInputStream(file);
                AbDataInputStream iData = new AbDataInputStream(iFile);
                String decryptedUserName = JString.newString(DatabaseEncoder.decode(iData.readUTF()));
                String decryptedPassword = JString.newString(DatabaseEncoder.decode(iData.readUTF()));
                this.setUserName(new WeakCrypt(1).decrypt(decryptedUserName));
                this.setPassword(new WeakCrypt(2).decrypt(decryptedPassword));
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER))
                {
                    this.logUtil.putF(JR.cat("Not a File - Failed Loading: ", JR.str(JR.toString(FILEABPATH))), this, "read");
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADERERROR))
            {
                this.logUtil.putF("Failed", this, "read");
            }
        }
        }
    

        public static void setHasRead(bool value)
        {
        InstallerInfo.hasRead = value;
        }
    

        public virtual void setUserName(String userName)
        {
        InstallerInfo.userName = userName;
        }
    

        public virtual void setPassword(String password)
        {
        InstallerInfo.password = password;
        }
    

        public void updateIfNeeded()
        {
        if (!(InstallerInfo.hasRead))
        {
            InstallerInfo.hasRead = true;
            this.read();
            if ((InstallerInfo.userName == null) || (InstallerInfo.password == null))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRELOADER))
                {
                    this.logUtil.putF("Failed", this, "updateIfNeeded");
                }
            }
        }
        }
    

        public virtual String getUserName()
        {
        this.updateIfNeeded();
        return InstallerInfo.userName;
        }
    

        public virtual String getPassword()
        {
        this.updateIfNeeded();
        return InstallerInfo.password;
        }
    

        public virtual bool isValid(String userName, String password)
        {
        this.updateIfNeeded();
        if ((((InstallerInfo.userName != null) && (JString.compareTo(InstallerInfo.userName, userName) == 0)) && (InstallerInfo.password != null)) && (JString.compareTo(InstallerInfo.password, password) == 0))
        {
            return true;
        }
        return false;
        }
    }
}

