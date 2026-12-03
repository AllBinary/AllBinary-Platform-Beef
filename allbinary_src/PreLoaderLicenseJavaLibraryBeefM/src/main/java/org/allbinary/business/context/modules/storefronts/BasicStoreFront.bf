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

    public class BasicStoreFront : BasicStoreFrontInterface
    {
        public String name;
        public String userName;
        public String basketName;
        public String homeHostName;
        public String homeHostNamePath;
        public String hostName;
        public String hostNamePath;
        public String testHomeHostName;
        public String testHomeHostNamePath;
        public String testHostName;
        public String testHostNamePath;
        public String imagePath;
        public String staticPath;
        public String categoryPath;
        public String inventoryControl;
        public String subStores;
        public String tagLocation;
        public String packageLocation;
        public String ftp;
        public String ftpPath;
        public String ftpUserName;
        public String ftpPassword;
        public String testFtp;
        public String testFtpPath;
        public String testFtpUserName;
        public String testFtpPassword;
        public String timeCreated;
        public String lastModified;
    

        public this()
        {
        }
    

        public this(HashMap storeHashMap)
        {
        StoreFrontData storeFrontData = StoreFrontData.getInstance();
        this.name = ((String)(Object)(storeHashMap.get(storeFrontData.NAME)));
        this.userName = ((String)(Object)(storeHashMap.get(UserData.USERNAME)));
        this.basketName = ((String)(Object)(storeHashMap.get(storeFrontData.NAME)));
        this.homeHostName = ((String)(Object)(storeHashMap.get(storeFrontData.HOMEHOSTNAME)));
        this.homeHostNamePath = ((String)(Object)(storeHashMap.get(storeFrontData.HOMEHOSTNAMEPATH)));
        this.hostName = ((String)(Object)(storeHashMap.get(storeFrontData.HOSTNAME)));
        this.hostNamePath = ((String)(Object)(storeHashMap.get(storeFrontData.HOSTNAMEPATH)));
        this.testHomeHostName = ((String)(Object)(storeHashMap.get(storeFrontData.TESTHOMEHOSTNAME)));
        this.testHomeHostNamePath = ((String)(Object)(storeHashMap.get(storeFrontData.TESTHOMEHOSTNAMEPATH)));
        this.testHostName = ((String)(Object)(storeHashMap.get(storeFrontData.TESTHOSTNAME)));
        this.testHostNamePath = ((String)(Object)(storeHashMap.get(storeFrontData.TESTHOSTNAMEPATH)));
        this.imagePath = ((String)(Object)(storeHashMap.get(storeFrontData.IMAGEPATH)));
        this.staticPath = ((String)(Object)(storeHashMap.get(storeFrontData.STATICPATH)));
        this.categoryPath = ((String)(Object)(storeHashMap.get(storeFrontData.CATEGORYPATH)));
        this.inventoryControl = ((String)(Object)(storeHashMap.get(storeFrontData.INVENTORYCONTROL)));
        this.subStores = ((String)(Object)(storeHashMap.get(storeFrontData.SUBSTORES)));
        this.tagLocation = ((String)(Object)(storeHashMap.get(storeFrontData.TAGLOCATION)));
        this.packageLocation = ((String)(Object)(storeHashMap.get(storeFrontData.PACKAGELOCATION)));
        this.ftp = ((String)(Object)(storeHashMap.get(storeFrontData.FTP)));
        this.ftpPath = ((String)(Object)(storeHashMap.get(storeFrontData.FTPPATH)));
        this.ftpUserName = ((String)(Object)(storeHashMap.get(storeFrontData.FTPUSERNAME)));
        this.ftpPassword = ((String)(Object)(storeHashMap.get(storeFrontData.FTPPASSWORD)));
        this.testFtp = ((String)(Object)(storeHashMap.get(storeFrontData.TESTFTP)));
        this.testFtpPath = ((String)(Object)(storeHashMap.get(storeFrontData.TESTFTPPATH)));
        this.testFtpUserName = ((String)(Object)(storeHashMap.get(storeFrontData.TESTFTPUSERNAME)));
        this.testFtpPassword = ((String)(Object)(storeHashMap.get(storeFrontData.TESTFTPPASSWORD)));
        this.timeCreated = ((String)(Object)(storeHashMap.get(EntryData.getInstance().TIMECREATED)));
        this.lastModified = ((String)(Object)(storeHashMap.get(EntryData.getInstance().LASTMODIFIED)));
        }
    

        public virtual String getTestHtmlPath()
        {
        return JR.cat(JR.str(URLGLOBALS.getTestHtmlPath()), JR.str(this.getCurrentHostNamePath()));
        }
    

        public virtual String getCurrentHostName()
        {
        String location = null;
        if (URLGLOBALS.isTestingMode())
        {
            location = this.getTestHostName();
        }
        else
        {
            location = this.getHostName();
        }
        return location;
        }
    

        public virtual String getCurrentHostNamePath()
        {
        String location = null;
        if (URLGLOBALS.isTestingMode())
        {
            location = this.getTestHostNamePath();
        }
        else
        {
            location = this.getHostNamePath();
        }
        return location;
        }
    

        public virtual String getCurrentHomeHostName()
        {
        String location = null;
        if (URLGLOBALS.isTestingMode())
        {
            location = this.getTestHomeHostName();
        }
        else
        {
            location = this.getHomeHostName();
        }
        return location;
        }
    

        public virtual String getCurrentHomeHostNamePath()
        {
        String location = null;
        if (URLGLOBALS.isTestingMode())
        {
            location = this.getTestHomeHostNamePath();
        }
        else
        {
            location = this.getHomeHostNamePath();
        }
        return location;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getUserName()
        {
        return this.userName;
        }
    

        public virtual String getBasketName()
        {
        return this.basketName;
        }
    

        public virtual String getHomeHostName()
        {
        return this.homeHostName;
        }
    

        public virtual String getHomeHostNamePath()
        {
        return this.homeHostNamePath;
        }
    

        public virtual String getHostName()
        {
        return this.hostName;
        }
    

        public virtual String getHostNamePath()
        {
        return this.hostNamePath;
        }
    

        public virtual String getTestHomeHostName()
        {
        return this.testHomeHostName;
        }
    

        public virtual String getTestHomeHostNamePath()
        {
        return this.testHomeHostNamePath;
        }
    

        public virtual String getTestHostName()
        {
        return this.testHostName;
        }
    

        public virtual String getTestHostNamePath()
        {
        return this.testHostNamePath;
        }
    

        public virtual String getStaticPath()
        {
        return this.staticPath;
        }
    

        public virtual String getCategoryPath()
        {
        return this.categoryPath;
        }
    

        public virtual String getInventoryControl()
        {
        return this.inventoryControl;
        }
    

        public virtual BasicArrayList getSubStores()
        {
        {
            Tokenizer tokenizer = new Tokenizer(CommonSeps.getInstance().SEMICOLON);
            BasicArrayList subStoreVector = tokenizer.getTokensFromString(this.subStores, new BasicArrayListD());
            return subStoreVector;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual String getTagLocation()
        {
        return this.tagLocation;
        }
    

        public virtual String getPackageLocation()
        {
        return this.packageLocation;
        }
    

        public virtual String getFtp()
        {
        return this.ftp;
        }
    

        public virtual String getFtpUserName()
        {
        return this.ftpUserName;
        }
    

        public virtual String getFtpPassword()
        {
        return this.ftpPassword;
        }
    

        public virtual String getTestFtp()
        {
        return this.testFtp;
        }
    

        public virtual String getTestFtpUserName()
        {
        return this.testFtpUserName;
        }
    

        public virtual String getTestFtpPassword()
        {
        return this.testFtpPassword;
        }
    

        public virtual String getFtpPath()
        {
        return this.ftpPath;
        }
    

        public virtual String getTestFtpPath()
        {
        return this.testFtpPath;
        }
    

        public virtual String getTimeCreated()
        {
        return this.timeCreated;
        }
    

        public virtual String getLastModified()
        {
        return this.lastModified;
        }
    }
}

