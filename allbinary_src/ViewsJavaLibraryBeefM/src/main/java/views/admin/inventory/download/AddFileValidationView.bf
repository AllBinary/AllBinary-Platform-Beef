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

    public class AddFileValidationView : DownloadableInventoryItemView, ValidationComponentInterface
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public const String ADDPRODUCT = "Finish";
        public const String ADDANOTHERDOWNLOADABLE = "Add Another";

        public void jfields_AddFileValidationView()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_AddFileValidationView();
        
        }
    

        public virtual Object isValid()
        {
        {
            String command = ((String)(Object)(this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND)));
            if (StringValidationUtil.getInstance().isEmpty(command) || ((JString.compareTo(command, AddFileValidationView.ADDPRODUCT) != 0) && (JString.compareTo(command, AddFileValidationView.ADDANOTHERDOWNLOADABLE) != 0)))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF(JR.cat("Invalid AdminCommand=", JR.str(command)), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            {
                InventoryEntity inventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance();
                this.itemInterface = inventoryEntity.getItem(this.id);
            }
            if (JR.jcatching)
            {
                MoneyException e = (MoneyException)(JR.jcaught);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.put("Existing Item With MoneyException", this, this.commonStrings.IS_VALID, e);
                }
            }
            if (this.itemInterface == null)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("Item Does Not Exist", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if (JR.same(new BasicItemValidation(this.itemInterface).isValid(), false))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("BasicItem is not valid", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName());
            String fullCategory = JR.toString(new StringMaker().append_(URLGLOBALS.getWebappPath()).append_(storeFrontInterface.getCurrentHostNamePath()).append_(this.itemInterface.getCategory()));
            AbFile categoryFile = AbFile.createAbFile(fullCategory);
            if (!(categoryFile.isDirectory()))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF(JR.cat("Category Does Not Exist: ", JR.str(fullCategory)), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            Object downloadableFileObject = this.getRequestHashMap().get(DownloadItemData.FILE);
            if (HttpFileUploadUtil.getInstance().isValid(downloadableFileObject))
            {
                FileItem fileItem = ((FileItem)(Object)(downloadableFileObject));
                String fileName = fileItem.getName();
                int64 size = fileItem.getSize();
                HttpFileUploadUtil.log(fileItem);
                if (JR.same(this.isValid(fileName, size), false))
                {
                    return false;
                }
                else
                {
                    this.processFile(fileItem);
                    this.getRequestHashMap().put(DownloadItemData.SIZE, JLong.toString(size));
                }
            }
            else
            {
                this.getRequestHashMap().remove(DownloadItemData.FILE);
            }
            Object licenseFileObject = this.getRequestHashMap().get(DownloadItemData.LICENSE_FILE);
            if (HttpFileUploadUtil.getInstance().isValid(licenseFileObject))
            {
                FileItem fileItem = ((FileItem)(Object)(licenseFileObject));
                String fileName = fileItem.getName();
                int64 size = fileItem.getSize();
                HttpFileUploadUtil.log(fileItem);
                if (JR.same(this.isValid(fileName, size), false))
                {
                }
                else
                {
                    this.processFile(fileItem);
                }
            }
            else
            {
                this.getRequestHashMap().remove(DownloadItemData.LICENSE_FILE);
            }
            Object extraFilesObject = this.getRequestHashMap().get(DownloadItemData.EXTRA_FILES);
            if (HttpFileUploadUtil.getInstance().isValid(extraFilesObject))
            {
                FileItem fileItem = ((FileItem)(Object)(extraFilesObject));
                String fileName = fileItem.getName();
                int64 size = fileItem.getSize();
                HttpFileUploadUtil.log(fileItem);
                if (JR.same(this.isValid(fileName, size), false))
                {
                }
                else
                {
                    this.processFile(fileItem);
                    this.unzip(fileItem);
                }
            }
            else
            {
                this.getRequestHashMap().remove(DownloadItemData.EXTRA_FILES);
            }
            HashMap hashMap = this.getRequestHashMap();
            hashMap.put(this.basicItemData.ID, this.itemInterface.getId());
            Object licenseObject = hashMap.get(DownloadItemData.LICENSE_FILE);
            if (licenseObject != null)
            {
                hashMap.put(DownloadItemData.LICENSE_FILE, (((FileItem)(Object)(licenseObject))).getName());
            }
            else
            {
                hashMap.put(DownloadItemData.LICENSE_FILE, StringUtil.getInstance().EMPTY_STRING);
            }
            Object fileObject = hashMap.get(DownloadItemData.FILE);
            if (fileObject != null)
            {
                hashMap.put(DownloadItemData.FILE, (((FileItem)(Object)(fileObject))).getName());
            }
            else
            {
                hashMap.put(DownloadItemData.FILE, StringUtil.getInstance().EMPTY_STRING);
            }
            this.downloadableItem = new DownloadableItem(hashMap);
            DownloadableItemValidation downloadableItemValidation = new DownloadableItemValidation(this.downloadableItem);
            if (JR.same(downloadableItemValidation.isValid(), false))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("DownloadableItem is not valid", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Exception in validation", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public virtual String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            String command = ((String)(Object)(this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND)));
            if (StringValidationUtil.getInstance().isEmpty(command) || ((JString.compareTo(command, AddFileValidationView.ADDPRODUCT) != 0) && (JString.compareTo(command, AddFileValidationView.ADDANOTHERDOWNLOADABLE) != 0)))
            {
                return StringUtil.getInstance().EMPTY_STRING;
            }
            if (this.itemInterface == null)
            {
                String ITEM_NOT_FOUND = "Item Does Not Exist";
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF(ITEM_NOT_FOUND, this, "validationInfo()");
                }
                return ITEM_NOT_FOUND;
            }
            BasicItemValidation basicItemValidation = new BasicItemValidation(this.itemInterface);
            if (JR.same(basicItemValidation.isValid(), false))
            {
                stringBuffer.append_(basicItemValidation.validationInfo());
                stringBuffer.append_("<br/>");
            }
            StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName());
            String fullCategory = JR.toString(new StringMaker().append_(URLGLOBALS.getWebappPath()).append_(storeFrontInterface.getCurrentHostNamePath()).append_(this.itemInterface.getCategory()));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Category: ", JR.str(fullCategory)), this, "validationInfo()");
            }
            AbFile categoryFile = AbFile.createAbFile(fullCategory);
            if (!(categoryFile.isDirectory()))
            {
                stringBuffer.append_("Category ");
                stringBuffer.append_(this.itemInterface.getCategory());
                stringBuffer.append_(" does not exist.");
                stringBuffer.append_("<br />");
            }
            Object downloadableFileObject = this.getRequestHashMap().get(DownloadItemData.FILE);
            if (HttpFileUploadUtil.getInstance().isValid(downloadableFileObject))
            {
                FileItem fileItem = ((FileItem)(Object)(downloadableFileObject));
                String fileName = fileItem.getName();
                int64 size = fileItem.getSize();
                this.validationInfo(stringBuffer, fileName, size);
            }
            else
            {
                stringBuffer.append_("Download File Missing");
                stringBuffer.append_("<br/>");
            }
            Object licenseFileObject = this.getRequestHashMap().get(DownloadItemData.LICENSE_FILE);
            if (HttpFileUploadUtil.getInstance().isValid(licenseFileObject))
            {
                FileItem fileItem = ((FileItem)(Object)(licenseFileObject));
                String fileName = fileItem.getName();
                int64 size = fileItem.getSize();
                this.validationInfo(stringBuffer, fileName, size);
            }
            else
            {
            }
            Object extraFilesObject = this.getRequestHashMap().get(DownloadItemData.EXTRA_FILES);
            if (HttpFileUploadUtil.getInstance().isValid(extraFilesObject))
            {
                FileItem fileItem = ((FileItem)(Object)(extraFilesObject));
                String fileName = fileItem.getName();
                int64 size = fileItem.getSize();
                this.validationInfo(stringBuffer, fileName, size);
            }
            else
            {
            }
            if (this.downloadableItem != null)
            {
                DownloadableItemValidation downloadableItemValidation = new DownloadableItemValidation(this.downloadableItem);
                if (JR.same(downloadableItemValidation.isValid(), false))
                {
                    String log = downloadableItemValidation.validationInfo();
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                    {
                        this.logUtil.putF(log, this, this.commonStrings.IS_VALID);
                    }
                    stringBuffer.append_(log);
                    stringBuffer.append_("<br/>");
                }
            }
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Getting Validation Info";
        }
        }
    

        public Object isValid(String fileName, int64 size)
        {
        FileData fileData = FileData.getInstance();
        if (size > fileData.MINDOWNLOADABLEFILESIZE)
        {
            if (size < fileData.MAXDOWNLOADABLEFILESIZE)
            {
                if (!(StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)))
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                    {
                        StringMaker stringBuffer = new StringMaker();
                        stringBuffer.append_("File name is not valid: ");
                        stringBuffer.append_(fileName);
                        this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
                    }
                    return false;
                }
                else
                {
                }
            }
            else
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_("File Size To Large: ");
                    stringBuffer.appendlong(size);
                    stringBuffer.append_(">");
                    stringBuffer.appendint(fileData.MAXDOWNLOADABLEFILESIZE);
                    this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
        }
        else
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("File Size To Small: ");
                stringBuffer.appendlong(size);
                stringBuffer.append_(">");
                stringBuffer.appendint(fileData.MINDOWNLOADABLEFILESIZE);
                this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
            }
            return false;
        }
        return true;
        }
    

        public void validationInfo(StringMaker stringBuffer, String fileName, int64 size)
        {
        FileData fileData = FileData.getInstance();
        if (size > fileData.MINDOWNLOADABLEFILESIZE)
        {
            if (size < fileData.MAXDOWNLOADABLEFILESIZE)
            {
                if (!(StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)))
                {
                    stringBuffer.append_("File Name must be more than ");
                    stringBuffer.appendint(fileData.MINLEN);
                    stringBuffer.append_(" and less than ");
                    stringBuffer.appendint(fileData.MAXLEN);
                    stringBuffer.append_(" characters in length: ");
                    stringBuffer.append_(fileName);
                    stringBuffer.append_("<br/>");
                }
                else
                {
                }
            }
            else
            {
                stringBuffer.append_("File Is Not The Right Size. ");
                stringBuffer.appendint(fileData.MINDOWNLOADABLEFILESIZE);
                stringBuffer.append_("< >");
                stringBuffer.appendint(fileData.MAXDOWNLOADABLEFILESIZE);
                stringBuffer.append_("<br/>");
            }
        }
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

