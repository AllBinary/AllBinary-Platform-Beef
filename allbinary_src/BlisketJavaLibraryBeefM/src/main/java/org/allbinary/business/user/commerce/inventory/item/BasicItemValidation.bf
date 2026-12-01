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

    public class BasicItemValidation : Validation
    {
        public LogUtil logUtil;
        public int32 MAXWEIGHT;
        public int32 MAXPRICE;
        public ItemInterface itemInterface;

        public void jfields_BasicItemValidation()
        {
            this.logUtil = LogUtil.getInstance();
            this.MAXWEIGHT = 14;
            this.MAXPRICE = 14;
        }
    

        public this(ItemInterface itemInterface)
        {
            this.jfields_BasicItemValidation();
        this.itemInterface = itemInterface;
        }
    

        public override Object isValid()
        {
        {
            if (((this.itemInterface.getId() == null) || (JString.length(this.itemInterface.getId()) < 1)) || (JString.length(this.itemInterface.getId()) > AbSqlData.MAXNUM))
            {
                return false;
            }
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            if ((this.itemInterface.getId() != null) && (!(stringValidationUtil.isNumber(this.itemInterface.getId()))))
            {
                return false;
            }
            if (((this.itemInterface.getNumber() == null) || (JString.length(this.itemInterface.getNumber()) < 1)) || (JString.length(this.itemInterface.getNumber()) > AbSqlData.MAXNUM))
            {
                return false;
            }
            if ((this.itemInterface.getNumber() != null) && (!(stringValidationUtil.isNumber(this.itemInterface.getNumber()))))
            {
                return false;
            }
            if (((this.itemInterface.getInBaskets() == null) || (JString.length(this.itemInterface.getInBaskets()) < 1)) || (JString.length(this.itemInterface.getInBaskets()) > AbSqlData.MAXNUM))
            {
                return false;
            }
            if ((this.itemInterface.getInBaskets() != null) && (!(stringValidationUtil.isNumber(this.itemInterface.getInBaskets()))))
            {
                return false;
            }
            if (((this.itemInterface.getWeight() == null) || (JString.length(this.itemInterface.getWeight()) < 1)) || (JString.length(this.itemInterface.getWeight()) > this.MAXWEIGHT))
            {
                return false;
            }
            if ((this.itemInterface.getWeight() != null) && (!(stringValidationUtil.isNumber(this.itemInterface.getWeight()))))
            {
                return false;
            }
            if (((this.itemInterface.getEnabled() == null) || (JString.length(this.itemInterface.getEnabled()) < 1)) || (JString.length(this.itemInterface.getEnabled()) > AbSqlData.MAXSTRING))
            {
                return false;
            }
            if (((this.itemInterface.getNewOrUsed() == null) || (JString.length(this.itemInterface.getNewOrUsed()) < 1)) || (JString.length(this.itemInterface.getNewOrUsed()) > AbSqlData.MAXSTRING))
            {
                return false;
            }
            if (((this.itemInterface.getSummary() == null) || (JString.length(this.itemInterface.getSummary()) < 1)) || (JString.length(this.itemInterface.getSummary()) > AbSqlData.MAXSTRING))
            {
                return false;
            }
            if (((this.itemInterface.getDescription() == null) || (JString.length(this.itemInterface.getDescription()) < 1)) || (JString.length(this.itemInterface.getDescription()) > AbSqlData.MAXBLOB))
            {
                return false;
            }
            if (((this.itemInterface.getKeywords() == null) || (JString.length(this.itemInterface.getKeywords()) < 1)) || (JString.length(this.itemInterface.getKeywords()) > AbSqlData.MAXSTRING))
            {
                return false;
            }
            if (((this.itemInterface.getCategory() == null) || (JString.length(this.itemInterface.getCategory()) < 1)) || (JString.length(this.itemInterface.getCategory()) > AbSqlData.MAXSTRING))
            {
                return false;
            }
            if (((this.itemInterface.getType() == null) || (JString.length(this.itemInterface.getType()) < 1)) || (JString.length(this.itemInterface.getType()) > AbSqlData.MAXSTRING))
            {
                return false;
            }
            if ((this.itemInterface.getPrice() == null) || (!(this.itemInterface.getPrice().isValid())))
            {
                return false;
            }
            if (((this.itemInterface.getCustoms() == null) || (JString.length(this.itemInterface.getCustoms()) < 1)) || (JString.length(this.itemInterface.getCustoms()) > AbSqlData.MAXNUM))
            {
                return false;
            }
            if (((this.itemInterface.getDownloads() == null) || (JString.length(this.itemInterface.getDownloads()) < 1)) || (JString.length(this.itemInterface.getDownloads()) > AbSqlData.MAXNUM))
            {
                return false;
            }
            if (((this.itemInterface.getGroups() == null) || (JString.length(this.itemInterface.getGroups()) < 1)) || (JString.length(this.itemInterface.getGroups()) > AbSqlData.MAXNUM))
            {
                return false;
            }
            if (((this.itemInterface.getOptions() == null) || (JString.length(this.itemInterface.getOptions()) < 1)) || (JString.length(this.itemInterface.getOptions()) > AbSqlData.MAXNUM))
            {
                return false;
            }
            if (((this.itemInterface.getPermissions() == null) || (JString.length(this.itemInterface.getPermissions()) < 1)) || (JString.length(this.itemInterface.getPermissions()) > AbSqlData.MAXNUM))
            {
                return false;
            }
            if (((this.itemInterface.getSpecials() == null) || (JString.length(this.itemInterface.getSpecials()) < 1)) || (JString.length(this.itemInterface.getSpecials()) > AbSqlData.MAXNUM))
            {
                return false;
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
            if (((this.itemInterface.getId() == null) || (JString.length(this.itemInterface.getId()) < 1)) || (JString.length(this.itemInterface.getId()) > AbSqlData.MAXNUM))
            {
                stringBuffer.append_(JR.cat(JR.cat("Id is invalid. Must be number < ", JR.str(AbSqlData.MAXNUM)), " and > 0 digits.<br />"));
            }
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            if ((this.itemInterface.getId() != null) && (!(stringValidationUtil.isNumber(this.itemInterface.getId()))))
            {
                stringBuffer.append_("Id is invalid. Must be > 0.<br />");
            }
            if (((this.itemInterface.getNumber() == null) || (JString.length(this.itemInterface.getNumber()) < 1)) || (JString.length(this.itemInterface.getNumber()) > AbSqlData.MAXNUM))
            {
                stringBuffer.append_(JR.cat(JR.cat("Number of items is invalid. Must be number < ", JR.str(AbSqlData.MAXNUM)), " and > 0 digits.<br />"));
            }
            if ((this.itemInterface.getNumber() != null) && (!(stringValidationUtil.isNumber(this.itemInterface.getNumber()))))
            {
                stringBuffer.append_("Number of items value is not a valid number.<br />");
            }
            if (((this.itemInterface.getInBaskets() == null) || (JString.length(this.itemInterface.getInBaskets()) < 1)) || (JString.length(this.itemInterface.getInBaskets()) > AbSqlData.MAXNUM))
            {
                stringBuffer.append_(JR.cat(JR.cat("Number in baskets is invalid. Must be < ", JR.str(AbSqlData.MAXNUM)), " and > 0 digits.<br />"));
            }
            if ((this.itemInterface.getInBaskets() != null) && (!(stringValidationUtil.isNumber(this.itemInterface.getInBaskets()))))
            {
                stringBuffer.append_("In Baskets value is not a valid number.<br />");
            }
            if (((this.itemInterface.getWeight() == null) || (JString.length(this.itemInterface.getWeight()) < 1)) || (JString.length(this.itemInterface.getWeight()) > this.MAXWEIGHT))
            {
                stringBuffer.append_(JR.cat(JR.cat("Weight value is invalid. Must be < ", JR.str(this.MAXWEIGHT)), " and > 0 digits.<br />"));
            }
            if ((this.itemInterface.getWeight() != null) && (!(stringValidationUtil.isNumber(this.itemInterface.getWeight()))))
            {
                stringBuffer.append_("Weight value is not a valid number.<br />");
            }
            if (((this.itemInterface.getEnabled() == null) || (JString.length(this.itemInterface.getEnabled()) < 1)) || (JString.length(this.itemInterface.getEnabled()) > AbSqlData.MAXSTRING))
            {
                stringBuffer.append_(JR.cat(JR.cat("For Sale value is invalid. Must be < ", JR.str(AbSqlData.MAXSTRING)), " and > 0 characters long.<br />"));
            }
            if (((this.itemInterface.getNewOrUsed() == null) || (JString.length(this.itemInterface.getNewOrUsed()) < 1)) || (JString.length(this.itemInterface.getNewOrUsed()) > AbSqlData.MAXSTRING))
            {
                stringBuffer.append_(JR.cat(JR.cat("New Or Used value is invalid. Must be < ", JR.str(AbSqlData.MAXSTRING)), " and > 0 characters long.<br />"));
            }
            if (((this.itemInterface.getSummary() == null) || (JString.length(this.itemInterface.getSummary()) < 1)) || (JString.length(this.itemInterface.getSummary()) > AbSqlData.MAXSTRING))
            {
                stringBuffer.append_(JR.cat(JR.cat("Summary value is invalid. Must be < ", JR.str(AbSqlData.MAXSTRING)), " and > 0 characters long.<br />"));
            }
            if (((this.itemInterface.getDescription() == null) || (JString.length(this.itemInterface.getDescription()) < 1)) || (JString.length(this.itemInterface.getDescription()) > AbSqlData.MAXBLOB))
            {
                stringBuffer.append_(JR.cat(JR.cat("Description value is invalid. Must be < ", JR.str(AbSqlData.MAXBLOB)), " and > 0 characters long.<br />"));
            }
            if (((this.itemInterface.getKeywords() == null) || (JString.length(this.itemInterface.getKeywords()) < 1)) || (JString.length(this.itemInterface.getKeywords()) > AbSqlData.MAXSTRING))
            {
                stringBuffer.append_(JR.cat(JR.cat("Keywords value is invalid. Must be < ", JR.str(AbSqlData.MAXSTRING)), " and > 0 characters long.<br />"));
            }
            if (((this.itemInterface.getCategory() == null) || (JString.length(this.itemInterface.getCategory()) < 1)) || (JString.length(this.itemInterface.getCategory()) > AbSqlData.MAXSTRING))
            {
                stringBuffer.append_(JR.cat(JR.cat("Category value is invalid. Must be < ", JR.str(AbSqlData.MAXSTRING)), " and > 0 characters long.<br />"));
            }
            if (((this.itemInterface.getType() == null) || (JString.length(this.itemInterface.getType()) < 1)) || (JString.length(this.itemInterface.getType()) > AbSqlData.MAXSTRING))
            {
                stringBuffer.append_(JR.cat(JR.cat("Type value is invalid. Must be < ", JR.str(AbSqlData.MAXSTRING)), " and > 0 characters long.<br />"));
            }
            if ((this.itemInterface.getPrice() == null) || (!(this.itemInterface.getPrice().isValid())))
            {
                stringBuffer.append_(JR.cat(JR.cat("Price value is invalid. Must be < ", JR.str(this.MAXPRICE)), " and > 0 in length.<br />"));
            }
            if (((this.itemInterface.getCustoms() == null) || (JString.length(this.itemInterface.getCustoms()) < 1)) || (JString.length(this.itemInterface.getCustoms()) > AbSqlData.MAXNUM))
            {
                stringBuffer.append_(JR.cat(JR.cat("Custom items value is invalid. Must be number < ", JR.str(AbSqlData.MAXNUM)), " and > 0 digits.<br />"));
            }
            if (((this.itemInterface.getDownloads() == null) || (JString.length(this.itemInterface.getDownloads()) < 1)) || (JString.length(this.itemInterface.getDownloads()) > AbSqlData.MAXNUM))
            {
                stringBuffer.append_(JR.cat(JR.cat("Downloadable item value is invalid. Must be number < ", JR.str(AbSqlData.MAXNUM)), " and > 0 digits.<br />"));
            }
            if (((this.itemInterface.getGroups() == null) || (JString.length(this.itemInterface.getGroups()) < 1)) || (JString.length(this.itemInterface.getGroups()) > AbSqlData.MAXNUM))
            {
                stringBuffer.append_(JR.cat(JR.cat("Group item value is invalid. Must be number < ", JR.str(AbSqlData.MAXNUM)), " and > 0 digits.<br />"));
            }
            if (((this.itemInterface.getOptions() == null) || (JString.length(this.itemInterface.getOptions()) < 1)) || (JString.length(this.itemInterface.getOptions()) > AbSqlData.MAXNUM))
            {
                stringBuffer.append_(JR.cat(JR.cat("Option item value is invalid. Must be number < ", JR.str(AbSqlData.MAXNUM)), " and > 0 digits.<br />"));
            }
            if (((this.itemInterface.getPermissions() == null) || (JString.length(this.itemInterface.getPermissions()) < 1)) || (JString.length(this.itemInterface.getPermissions()) > AbSqlData.MAXNUM))
            {
                stringBuffer.append_(JR.cat(JR.cat("Permission item value is invalid. Must be number < ", JR.str(AbSqlData.MAXNUM)), " and > 0 digits.<br />"));
            }
            if (((this.itemInterface.getSpecials() == null) || (JString.length(this.itemInterface.getSpecials()) < 1)) || (JString.length(this.itemInterface.getSpecials()) > AbSqlData.MAXNUM))
            {
                stringBuffer.append_(JR.cat(JR.cat("Special item value is invalid. Must be number < ", JR.str(AbSqlData.MAXNUM)), " and > 0 digits.<br />"));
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

