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

    public class UpdateFileValidationView : InventoryItemView, ValidationComponentInterface
    {
        public LogUtil logUtil;
        public static String UPDATEPRODUCT;

        static this()
        {
            UpdateFileValidationView.UPDATEPRODUCT = CommonStrings.getInstance().UPDATE;
        }

        public void jfields_UpdateFileValidationView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_UpdateFileValidationView();
        
        }
    

        public virtual Object isValid()
        {
        {
            String command = ((String)(Object)(this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND)));
            if ((command == null) || (JString.compareTo(command, UpdateFileValidationView.UPDATEPRODUCT) != 0))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF(JR.cat("Invalid AdminCommand=", JR.str(command)), this, this.commonStrings.IS_VALID);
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
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(URLGLOBALS.getWebappPath());
            stringBuffer.append_(storeFrontInterface.getCurrentHostNamePath());
            stringBuffer.append_(this.itemInterface.getCategory());
            String fullCategory = JR.toString(stringBuffer);
            AbFile categoryFile = AbFile.createAbFile(fullCategory);
            if (!(categoryFile.isDirectory()))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF(JR.cat("Category Does Not Exist: ", JR.str(fullCategory)), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            InventoryEntity inventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance();
            if (inventoryEntity.getItem(this.itemInterface.getId()) == null)
            {
                return false;
            }
            Object anyType = this.getRequestHashMap().get(this.basicItemData.IMAGE);
            if (HttpFileUploadUtil.getInstance().isValid(anyType))
            {
                FileItem fileItem = ((FileItem)(Object)(anyType));
                int64 size = fileItem.getSize();
                String fileName = fileItem.getName();
                HttpFileUploadUtil.log(fileItem);
                if (JR.same(this.isValid(fileName, size), false))
                {
                    return false;
                }
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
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
        StringMaker stringBuffer = new StringMaker();
        String command = ((String)(Object)(this.getRequestHashMap().get(GLOBALS2.ADMINCOMMAND)));
        if ((command == null) || (JString.compareTo(command, UpdateFileValidationView.UPDATEPRODUCT) != 0))
        {
            return CommonSeps.getInstance().SPACE;
        }
        stringBuffer.append_(new BasicItemValidation(this.itemInterface).validationInfo());
        StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName());
        String fullCategory = JR.cat(JR.cat(JR.str(((String)(Object)(URLGLOBALS.getWebappPath()))), JR.str(storeFrontInterface.getCurrentHostNamePath())), JR.str(this.itemInterface.getCategory()));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Category: ", JR.str(fullCategory)), this, "validationInfo()");
        }
        {
            if (InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.itemInterface.getId()) == null)
            {
                stringBuffer.append_("Item does not exist.<br>");
            }
        }
        if (JR.jcatching)
        {
            MoneyException e = (MoneyException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF("Existing Item With MoneyException", this, "validationInfo()");
            }
        }
        Object anyType = this.getRequestHashMap().get(this.basicItemData.IMAGE);
        if (HttpFileUploadUtil.getInstance().isValid(anyType))
        {
            FileItem fileItem = ((FileItem)(Object)(anyType));
            int64 size = fileItem.getSize();
            String fileName = fileItem.getName();
            String fileItemFieldName = fileItem.getFieldName();
            this.validationInfo(stringBuffer, fileName, fileItemFieldName, size);
        }
        return JR.toString(stringBuffer);
        }
    

        public Object isValid(String fileName, int64 size)
        {
        FileData fileData = FileData.getInstance();
        if (size > fileData.MINIMAGEFILESIZE)
        {
            if (size < fileData.MAXIMAGEFILESIZE)
            {
                if (!(StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)))
                {
                    return false;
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
                    stringBuffer.appendint(fileData.MAXIMAGEFILESIZE);
                    this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            this.processImageFiles();
        }
        return true;
        }
    

        public void validationInfo(StringMaker stringBuffer, String fileName, String fileItemFieldName, int64 size)
        {
        FileData fileData = FileData.getInstance();
        if (size > fileData.MINIMAGEFILESIZE)
        {
            if (JString.compareTo(fileItemFieldName, this.basicItemData.IMAGE) == 0)
            {
                if (size < fileData.MAXIMAGEFILESIZE)
                {
                    if (!(StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)))
                    {
                        stringBuffer.append_("FileName must be >");
                        stringBuffer.appendint(fileData.MINLEN);
                        stringBuffer.append_("and <");
                        stringBuffer.appendint(fileData.MAXLEN);
                        stringBuffer.append_("<br />");
                    }
                }
                else
                {
                    stringBuffer.append_("Image File Is Not The Right Size. ");
                    stringBuffer.appendint(fileData.MINIMAGEFILESIZE);
                    stringBuffer.append_("< > ");
                    stringBuffer.appendint(fileData.MAXIMAGEFILESIZE);
                    stringBuffer.append_("<br />");
                }
            }
        }
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

