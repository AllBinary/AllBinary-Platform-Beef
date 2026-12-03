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

    public class BlisketBackupFactory
    {
        public LogUtil logUtil;
        public StringUtil stringUtil;
        public CommonStrings commonStrings;
        public Directory directory;
        public static BlisketBackupFactory instance;

        static this()
        {
            BlisketBackupFactory.instance = new BlisketBackupFactory();
        }

        public this()
        {
            this.jfields_BlisketBackupFactory();
        }

        public void jfields_BlisketBackupFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.stringUtil = StringUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.directory = Directory.getInstance();
        }
    

        public static BlisketBackupFactory getInstance()
        {
        return BlisketBackupFactory.instance;
        }
    

        public BasicArrayList getFileBasicArrayList(String pathString)
        {
        AbPath path = new AbPath(pathString, this.stringUtil.EMPTY_STRING);
        AbFile file = AbFile.createAbFileFromAbPath(path);
        return this.directory.search(file, true);
        }
    

        public virtual void backup()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "backup()");
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(URLGLOBALS.getWebappPath());
            stringBuffer.append_(PATH_GLOBALS.getInstance().BACKUP_PATH);
            String backupPath = JR.toString(stringBuffer);
            AbPath path = new AbPath(backupPath, this.stringUtil.EMPTY_STRING);
            BasicArrayList fileBasicArrayList = this.getFileBasicArrayList(backupPath);
            this.backup(fileBasicArrayList, JR.cat(JR.str(path.toFileSystemString()), "backup.zip"));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e);
        }
        }
    

        public virtual void backupViews()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "backupViews()");
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(URLGLOBALS.getWebappPath());
            stringBuffer.append_(PATH_GLOBALS.getInstance().BACKUP_PATH);
            String backupPath = JR.toString(stringBuffer);
            AbPath path = new AbPath(backupPath, this.stringUtil.EMPTY_STRING);
            BasicArrayList fileBasicArrayList = new BasicArrayListD();
            StoreFrontsEntity storeFrontsEntity = StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance();
            BasicArrayList storeFrontNamesBasicArrayList = storeFrontsEntity.getStoreFrontNames();
            int32 size = storeFrontNamesBasicArrayList.size();
            String nextStore = null;
            String viewsPath = null;
            for (int32 index = 0; index < size; index++)
            {
                nextStore = ((String)(Object)(storeFrontNamesBasicArrayList.get(index)));
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(URLGLOBALS.getWebappPath());
                stringBuffer.append_(PATH_GLOBALS.getInstance().VIEWS_PATH);
                stringBuffer.append_(nextStore);
                viewsPath = JR.toString(stringBuffer);
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_("Backup Store Views: ");
                stringBuffer.append_(nextStore);
                stringBuffer.append_(" from: ");
                stringBuffer.append_(viewsPath);
                PreLogUtil.put(JR.toString(stringBuffer), this, "backupViews()");
                fileBasicArrayList.addAllList(this.getFileBasicArrayList(viewsPath));
            }
            this.backup(fileBasicArrayList, JR.cat(JR.str(path.toFileSystemString()), "backupViews.zip"));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "backupViews()", e);
        }
        }
    

        public virtual void backupResources()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "backupResources()");
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(URLGLOBALS.getWebappPath());
            stringBuffer.append_(PATH_GLOBALS.getInstance().BACKUP_PATH);
            String backupPath = JR.toString(stringBuffer);
            AbPath path = new AbPath(backupPath, this.stringUtil.EMPTY_STRING);
            BasicArrayList fileBasicArrayList = new BasicArrayListD();
            StoreFrontsEntity storeFrontsEntity = StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance();
            BasicArrayList storeFrontNamesBasicArrayList = storeFrontsEntity.getStoreFrontNames();
            int32 size = storeFrontNamesBasicArrayList.size();
            String nextStore = null;
            StoreFrontInterface storeFrontInterface = null;
            String resourcesPath = null;
            for (int32 index = 0; index < size; index++)
            {
                nextStore = ((String)(Object)(storeFrontNamesBasicArrayList.get(index)));
                storeFrontInterface = storeFrontsEntity.getStoreFrontInterface(nextStore);
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(URLGLOBALS.getWebappPath());
                stringBuffer.append_(storeFrontInterface.getCurrentHostNamePath());
                stringBuffer.append_(storeFrontInterface.getCategoryPath());
                resourcesPath = JR.toString(stringBuffer);
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_("Backup Store Resrouces: ");
                stringBuffer.append_(nextStore);
                stringBuffer.append_(" from: ");
                stringBuffer.append_(resourcesPath);
                PreLogUtil.put(JR.toString(stringBuffer), this, "backupResources()");
                fileBasicArrayList.addAllList(this.getFileBasicArrayList(resourcesPath));
            }
            this.backup(fileBasicArrayList, JR.cat(JR.str(path.toFileSystemString()), "backupResources.zip"));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "backupResources()", e);
        }
        }
    

        public virtual void backupJsps()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "backupJsps()");
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(URLGLOBALS.getWebappPath());
            stringBuffer.append_(PATH_GLOBALS.getInstance().BACKUP_PATH);
            String backupPath = JR.toString(stringBuffer);
            AbPath path = new AbPath(backupPath, this.stringUtil.EMPTY_STRING);
            BasicArrayList fileBasicArrayList = new BasicArrayListD();
            StoreFrontsEntity storeFrontsEntity = StoreFrontsEntityFactory.getInstance().getStoreFrontsEntityInstance();
            BasicArrayList storeFrontNamesBasicArrayList = storeFrontsEntity.getStoreFrontNames();
            int32 size = storeFrontNamesBasicArrayList.size();
            String nextStore = null;
            for (int32 index = 0; index < size; index++)
            {
                nextStore = ((String)(Object)(storeFrontNamesBasicArrayList.get(index)));
                PreLogUtil.put(JR.cat("Backup Store Jsps: ", JR.str(nextStore)), this, "backupJsps()");
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(URLGLOBALS.getWebappPath());
                stringBuffer.append_(nextStore);
                fileBasicArrayList.addAllList(this.getFileBasicArrayList(JR.toString(stringBuffer)));
            }
            this.backup(fileBasicArrayList, JR.cat(JR.str(path.toFileSystemString()), "backupJsps.zip"));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "backupJsps()", e);
        }
        }
    

        public virtual void backup(BasicArrayList fileBasicArrayList, String zipFile)
        {
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_("ZipFile: ");
            stringBuffer.append_(zipFile);
            stringBuffer.append_(" BasicArrayList: ");
            stringBuffer.appendint(fileBasicArrayList.size());
            PreLogUtil.put(JR.cat("Creating Backup Zip File: ", JR.str(JR.toString(stringBuffer))), this, "backup()");
            ZipFileUtil.getInstance().create(zipFile, fileBasicArrayList);
            this.logUtil.putF("Created Backup Zip File", this, "backup()");
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e);
        }
        }
    }
}

