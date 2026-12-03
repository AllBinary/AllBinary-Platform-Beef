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

    public class LogoValidation : Validation, DomNodeInterface
    {
        public LogUtil logUtil;
        public FileItem logoFileItem;
        public AbPath logoAbPath;
        public String logoFile;
        public bool isFile;

        public void jfields_LogoValidation()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_LogoValidation();
        this.isFile = false;
        this.logoAbPath = null;
        this.logoFile = null;
        }
    

        public this(Node node)
        {
            this.jfields_LogoValidation();
        this.isFile = false;
        this.logoAbPath = new AbPath(DomSearchHelper.getNode(LogoData.getInstance().IMAGEPATH, node.getChildNodes()).getNodeValue(), StringUtil.getInstance().EMPTY_STRING);
        this.logoFile = DomSearchHelper.getNode(LogoData.getInstance().IMAGEFILENAME, node.getChildNodes()).getNodeValue();
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_LogoValidation();
        this.isFile = true;
        this.getFormData(hashMap);
        }
    

        public virtual void getFormData(HashMap hashMap)
        {
        this.logoFileItem = ((FileItem)(Object)(hashMap.get(LogoData.getInstance().IMAGE)));
        this.logoAbPath = new AbPath(((String)(Object)(hashMap.get(LogoData.getInstance().IMAGEPATH))), StringUtil.getInstance().EMPTY_STRING);
        if (this.logoFileItem != null)
        {
            this.logoFile = HttpRequestUtil.getInstance().generateFileName(this.logoFileItem.getName());
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("HashMap: ");
            stringBuffer.append_(JR.toString(hashMap));
            stringBuffer.append_("\nLogoFileName: ");
            stringBuffer.append_(this.logoFile);
            this.logUtil.putF(JR.toString(stringBuffer), this, "getFormData()");
        }
        }
    

        public override Object isValid()
        {
        {
            Object valid = true;
            FileData fileData = FileData.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF("LogoValidation", this, this.commonStrings.IS_VALID);
            }
            if (!(StringValidationUtil.getInstance().isValidRequired(JR.toString(this.logoAbPath), 0, 512)))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF(JR.cat("logoPath is invalid: ", JR.str(JR.toString(this.logoAbPath))), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if (!(StringValidationUtil.getInstance().isValidRequired(this.logoFile, fileData.MINLEN, fileData.MAXLEN)))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF(JR.cat("logoFile is invalid: ", JR.str(this.logoFile)), this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            if (this.isFile)
            {
                if (this.logoFileItem == null)
                {
                    return false;
                }
                if ((this.logoFileItem.getSize() > fileData.MAXIMAGEFILESIZE) || (this.logoFileItem.getSize() < fileData.MINIMAGEFILESIZE))
                {
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                    {
                        this.logUtil.putF(JR.cat(JR.cat(JR.cat("Image File Is Not The Right Size. ", JR.str(fileData.MINIMAGEFILESIZE)), "< > "), JR.str(fileData.MAXIMAGEFILESIZE)), this, this.commonStrings.IS_VALID);
                    }
                    return false;
                }
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("Logo Validation: ", JR.str(valid)), this, this.commonStrings.IS_VALID);
            }
            return valid;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public override String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Logo is not valid.");
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
        }
        }
    

        public override Document toValidationInfoDoc()
        {
        return null;
        }
    

        public override Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public virtual HashMap toHashMap()
        {
        StringUtil stringUtil = StringUtil.getInstance();
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(LogoData.getInstance().IMAGE, stringUtil.EMPTY_STRING);
        if (this.logoFile != null)
        {
            hashMap.put(LogoData.getInstance().IMAGEPATH, JR.toString(this.logoAbPath));
            hashMap.put(LogoData.getInstance().IMAGEFILENAME, this.logoFile);
        }
        else
        {
            hashMap.put(LogoData.getInstance().IMAGEPATH, null);
            hashMap.put(LogoData.getInstance().IMAGEFILENAME, this.logoFile);
        }
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        HashMap hashMap = this.toHashMap();
        return ModDomHelper.createNameValueNodes(document, LogoData.getInstance().NAME, hashMap);
        }
    

        public virtual void processLogoFile()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Processing logoFile: ");
            stringBuffer.append_(JR.toString(this.logoAbPath));
            stringBuffer.append_(this.logoFile);
            this.logUtil.putF(JR.toString(stringBuffer), this, "processLogoFile()");
        }
        new LogoImageFileUtil(this.logoAbPath, this.logoFile).saveFiles(this.logoFileItem);
        }
    }
}

