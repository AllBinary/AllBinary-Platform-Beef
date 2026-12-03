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

    public class AddFileValidationView : InventoryItemView, ValidationComponentInterface
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public const String ADDPRODUCT = "Add Product";
        public static String NEXTSTEP;

        static this()
        {
            AddFileValidationView.NEXTSTEP = JR.cat(JR.str(CommonLabels.getInstance().NEXT), " Step");
        }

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
            if (StringValidationUtil.getInstance().isEmpty(command) || ((JString.compareTo(command, AddFileValidationView.ADDPRODUCT) != 0) && (JString.compareTo(command, AddFileValidationView.NEXTSTEP) != 0)))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_("Invalid AdminCommand: ");
                    stringBuffer.append_(command);
                    stringBuffer.append_(" must be: ");
                    stringBuffer.append_(AddFileValidationView.ADDPRODUCT);
                    stringBuffer.append_(" or ");
                    stringBuffer.append_(AddFileValidationView.NEXTSTEP);
                    this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            BasicItemValidation basicItemValidation = new BasicItemValidation(this.itemInterface);
            if (JR.same(basicItemValidation.isValid(), false))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF(basicItemValidation.validationInfo(), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName());
            this.itemInterface.setCategory(JR.cat(JR.str(storeFrontInterface.getCategoryPath()), JR.str(this.itemInterface.getCategory())));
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
            if (InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.itemInterface.getId()) != null)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("Item Already Exists", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            Object imageFileItemObject = this.getRequestHashMap().get(this.basicItemData.IMAGE);
            if (HttpFileUploadUtil.getInstance().isValid(imageFileItemObject))
            {
                FileItem fileItem = ((FileItem)(Object)(imageFileItemObject));
                String fileName = fileItem.getName();
                int64 size = fileItem.getSize();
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
            if (StringValidationUtil.getInstance().isEmpty(command) || ((JString.compareTo(command, AddFileValidationView.ADDPRODUCT) != 0) && (JString.compareTo(command, AddFileValidationView.NEXTSTEP) != 0)))
            {
                return StringUtil.getInstance().EMPTY_STRING;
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
                stringBuffer.append_(" does not exist.<br />");
            }
            {
                if (InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.itemInterface.getId()) != null)
                {
                    stringBuffer.append_("Id is already in use. Refresh the page for a valid id.<br/>");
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
                String fileName = fileItem.getName();
                String fileItemFieldName = fileItem.getFieldName();
                int64 size = fileItem.getSize();
                this.validationInfo(stringBuffer, fileName, fileItemFieldName, size);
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
        if (size > fileData.MINIMAGEFILESIZE)
        {
            if (size < fileData.MAXIMAGEFILESIZE)
            {
                if (!(StringValidationUtil.getInstance().isValidRequired(fileName, fileData.MINLEN, fileData.MAXLEN)))
                {
                    return false;
                }
                else
                {
                    AbPathData pathData = AbPathData.getInstance();
                    String extension_ = pathData.getExtension(fileName);
                    UploadMediaSingleton uploadMedia = UploadMediaSingleton.getInstance();
                    if ((!(uploadMedia.isWriterSupported(extension_))) && (!(uploadMedia.isReaderSupported(extension_))))
                    {
                        return false;
                    }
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
        else
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("File Size To Small: ");
                stringBuffer.appendlong(size);
                stringBuffer.append_(">");
                stringBuffer.appendint(fileData.MINIMAGEFILESIZE);
                this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
            }
            return false;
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
                        stringBuffer.append_(" and <");
                        stringBuffer.appendint(fileData.MAXLEN);
                        stringBuffer.append_("<br/>");
                    }
                    else
                    {
                        AbPathData pathData = AbPathData.getInstance();
                        String extension_ = pathData.getExtension(fileName);
                        UploadMediaSingleton uploadMedia = UploadMediaSingleton.getInstance();
                        if ((!(uploadMedia.isWriterSupported(extension_))) && (!(uploadMedia.isReaderSupported(extension_))))
                        {
                            stringBuffer.append_("Image type: ");
                            stringBuffer.append_(extension_);
                            stringBuffer.append_(" not supported.<br />");
                        }
                    }
                }
                else
                {
                    stringBuffer.append_("Image File Is To Large. ");
                    stringBuffer.appendint(fileData.MINIMAGEFILESIZE);
                    stringBuffer.append_(" < > ");
                    stringBuffer.appendint(fileData.MAXIMAGEFILESIZE);
                    stringBuffer.append_("<br/>");
                }
            }
        }
        else
        {
            stringBuffer.append_("Image File Is To Small. ");
            stringBuffer.appendint(fileData.MINIMAGEFILESIZE);
            stringBuffer.append_(" < > ");
            stringBuffer.appendint(fileData.MAXIMAGEFILESIZE);
            stringBuffer.append_("<br/>");
        }
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

