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

    public class DownloadableItemValidation : Validation
    {
        public LogUtil logUtil;
        public DownloadableItem downloadableItem;

        public void jfields_DownloadableItemValidation()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(DownloadableItem downloadableItem)
        {
            this.jfields_DownloadableItemValidation();
        this.downloadableItem = downloadableItem;
        }
    

        public override Object isValid()
        {
        {
            if (((this.downloadableItem.getId() == null) || (JString.length(this.downloadableItem.getId()) < 1)) || (JString.length(this.downloadableItem.getId()) > AbSqlData.MAXNUM))
            {
                return false;
            }
            if ((this.downloadableItem.getId() != null) && (!(StringValidationUtil.getInstance().isNumber(this.downloadableItem.getId()))))
            {
                return false;
            }
            if (((this.downloadableItem.getSystem() == null) || (JString.length(this.downloadableItem.getSystem()) < 1)) || (JString.length(this.downloadableItem.getSystem()) > AbSqlData.MAXSTRING))
            {
                return false;
            }
            if (((this.downloadableItem.getPlatform() == null) || (JString.length(this.downloadableItem.getPlatform()) < 1)) || (JString.length(this.downloadableItem.getPlatform()) > AbSqlData.MAXSTRING))
            {
                return false;
            }
            if (((this.downloadableItem.getSpecialName() == null) || (JString.length(this.downloadableItem.getSpecialName()) < 0)) || (JString.length(this.downloadableItem.getSpecialName()) > AbSqlData.MAXSTRING))
            {
                return false;
            }
            if (((this.downloadableItem.getVersion() == null) || (JString.length(this.downloadableItem.getVersion()) < 1)) || (JString.length(this.downloadableItem.getVersion()) > AbSqlData.MAXSTRING))
            {
                return false;
            }
            if (((this.downloadableItem.getChanges() == null) || (JString.length(this.downloadableItem.getChanges()) < 1)) || (JString.length(this.downloadableItem.getChanges()) > AbSqlData.MAXBLOB))
            {
                return false;
            }
            if (this.downloadableItem.getSize() == null)
            {
                return false;
            }
            else
            {
                String size = JR.toString(this.downloadableItem.getSize());
                if ((JString.length(size) < 1) || (JString.length(size) > AbSqlData.MAXNUM))
                {
                    return false;
                }
            }
            if (this.downloadableItem.getValidTime() == null)
            {
                return false;
            }
            else
            {
                String size = JR.toString(this.downloadableItem.getValidTime());
                if ((JString.length(size) < 1) || (JString.length(size) > AbSqlData.MAXNUM))
                {
                    return false;
                }
            }
            if (this.downloadableItem.getRetries() == null)
            {
                return false;
            }
            else
            {
                String size = JString.toString(this.downloadableItem.getRetries());
                if ((JString.length(size) < 1) || (JString.length(size) > AbSqlData.MAXNUM))
                {
                    return false;
                }
            }
            return true;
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
            if (((this.downloadableItem.getId() == null) || (JString.length(this.downloadableItem.getId()) < 1)) || (JString.length(this.downloadableItem.getId()) > AbSqlData.MAXNUM))
            {
                stringBuffer.append_("Id is invalid. Must be number < ");
                stringBuffer.appendint(AbSqlData.MAXNUM);
                stringBuffer.append_(" and > 0 digits.<br/>");
            }
            if ((this.downloadableItem.getId() != null) && (!(StringValidationUtil.getInstance().isNumber(this.downloadableItem.getId()))))
            {
                stringBuffer.append_("Id is invalid. Must be > 0.<br/>");
            }
            if (((this.downloadableItem.getSystem() == null) || (JString.length(this.downloadableItem.getSystem()) < 1)) || (JString.length(this.downloadableItem.getSystem()) > AbSqlData.MAXSTRING))
            {
                stringBuffer.append_("System value is invalid. Must be < ");
                stringBuffer.appendint(AbSqlData.MAXSTRING);
                stringBuffer.append_(" and > 0 characters long.<br/>");
            }
            if (((this.downloadableItem.getPlatform() == null) || (JString.length(this.downloadableItem.getPlatform()) < 1)) || (JString.length(this.downloadableItem.getPlatform()) > AbSqlData.MAXSTRING))
            {
                stringBuffer.append_("Platform value is invalid. Must be < ");
                stringBuffer.appendint(AbSqlData.MAXSTRING);
                stringBuffer.append_(" and > 0 characters long.<br/>");
            }
            if (((this.downloadableItem.getSpecialName() == null) || (JString.length(this.downloadableItem.getSpecialName()) < 0)) || (JString.length(this.downloadableItem.getSpecialName()) > AbSqlData.MAXSTRING))
            {
                stringBuffer.append_("Special Name value is invalid. Must be < ");
                stringBuffer.appendint(AbSqlData.MAXSTRING);
                stringBuffer.append_(" and > 0 characters long.<br/>");
            }
            if (((this.downloadableItem.getVersion() == null) || (JString.length(this.downloadableItem.getVersion()) < 1)) || (JString.length(this.downloadableItem.getVersion()) > AbSqlData.MAXSTRING))
            {
                stringBuffer.append_("Version value is invalid. Must be < ");
                stringBuffer.appendint(AbSqlData.MAXSTRING);
                stringBuffer.append_(" and > 0 characters long.<br/>");
            }
            if (((this.downloadableItem.getChanges() == null) || (JString.length(this.downloadableItem.getChanges()) < 0)) || (JString.length(this.downloadableItem.getChanges()) > AbSqlData.MAXBLOB))
            {
                stringBuffer.append_("Changes value is invalid. Must be < ");
                stringBuffer.appendint(AbSqlData.MAXBLOB);
                stringBuffer.append_(" and >= 0 characters long.<br/>");
            }
            if (this.downloadableItem.getSize() == null)
            {
                stringBuffer.append_("File Size is null");
            }
            else
            {
                String size = JR.toString(this.downloadableItem.getSize());
                if ((JString.length(size) < 1) || (JString.length(size) > AbSqlData.MAXNUM))
                {
                    stringBuffer.append_("File Size is invalid. Must be number < ");
                    stringBuffer.appendint(AbSqlData.MAXNUM);
                    stringBuffer.append_(" and > 0 digits.<br/>");
                }
            }
            if (this.downloadableItem.getValidTime() == null)
            {
                stringBuffer.append_("Valid Time is null");
            }
            else
            {
                String size = JR.toString(this.downloadableItem.getValidTime());
                if ((JString.length(size) < 1) || (JString.length(size) > AbSqlData.MAXNUM))
                {
                    stringBuffer.append_("Valid Time is invalid. Must be number < ");
                    stringBuffer.appendint(AbSqlData.MAXNUM);
                    stringBuffer.append_(" and > 0 digits.<br/>");
                }
            }
            if (this.downloadableItem.getRetries() == null)
            {
                stringBuffer.append_("Retries is null");
            }
            else
            {
                String size = JString.toString(this.downloadableItem.getRetries());
                if ((JString.length(size) < 1) || (JString.length(size) > AbSqlData.MAXNUM))
                {
                    stringBuffer.append_("Retries is invalid. Must be number < ");
                    stringBuffer.appendint(AbSqlData.MAXNUM);
                    stringBuffer.append_(" and > 0 digits.<br/>");
                }
            }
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
    }
}

