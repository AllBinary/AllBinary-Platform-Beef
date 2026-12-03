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

    public class BillingAddressHelper : Table
    {
        public LogUtil logUtil;
        public StringUtil stringUtil;
        public WeblisketSession weblisketSession;
        public HttpServletRequest request;
        public String userName;
        public StreetAddress streetAddress;
        public Portion portion;

        public void jfields_BillingAddressHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.stringUtil = StringUtil.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_BillingAddressHelper();
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.weblisketSession = new WeblisketSession(hashMap, pageContext);
        this.portion = new Portion(hashMap);
        this.getAddressForm();
        }
    

        public void getAddressForm()
        {
        this.userName = this.request.getParameter(UserData.USERNAME);
        if (this.userName == null)
        {
            this.userName = this.request.getParameter(WeblisketSessionData.REMOVABLEUSERNAME);
        }
        this.streetAddress = new StreetAddress(this.request);
        }
    

        public override String drop()
        {
        {
            String success = new BillingAddressesEntity(this.stringUtil.EMPTY_STRING).drop();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, this.commonStrings.DROP);
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to drop Admin table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error;
        }
        }
    

        public override String create()
        {
        {
            String success = new BillingAddressesEntity(this.stringUtil.EMPTY_STRING).createTable();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "create()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to create user table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "create()", e);
            }
            return error;
        }
        }
    

        public override String restore()
        {
        {
            String success = "Restore Successful";
            BillingAddressesEntity billingAddressesEntity = new BillingAddressesEntity(StringUtil.getInstance().EMPTY_STRING);
            String result = AbSqlTableUtil.getInstance().restoreTable(billingAddressesEntity, this.portion);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "restore()");
            }
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to restore backup";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "restore()", e);
            }
            return error;
        }
        }
    

        public override String backup()
        {
        {
            String success = "Backup Successful";
            String result = AbSqlTableUtil.getInstance().backupTable(new BillingAddressesEntity(StringUtil.getInstance().EMPTY_STRING));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "backup()");
            }
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to make backup";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "backup()", e);
            }
            return error;
        }
        }
    

        public override String insert()
        {
        {
            String success = "Successfully Added Billing Address";
            BillingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).add(this.streetAddress);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "add()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to add Billing Address";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "add()", e);
            }
            return error;
        }
        }
    

        public override String update()
        {
        {
            String success = "Successfully Updated Billing Address";
            BillingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).update(this.streetAddress);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF("Successfull update of a user Billing Address table", this, "update()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed update of a User Billing Address Table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
        }
    

        public String setToShippingAddress()
        {
        {
            ShippingAddressesEntityFactory shippingAddressesEntityFactory = ShippingAddressesEntityFactory.getInstance();
            StreetAddress streetAddress = shippingAddressesEntityFactory.getInstance(this.weblisketSession.getUserName()).getDefault();
            if (streetAddress != null)
            {
                shippingAddressesEntityFactory.getInstance(this.weblisketSession.getUserName()).add(streetAddress);
            }
            else
            {
                return "No Shipping Address";
            }
            return StringUtil.getInstance().EMPTY_STRING;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to Set Billing address to Shipping Address";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "setToShippingAddress()", e);
            }
            return error;
        }
        }
    

        public override String delete_()
        {
        {
            String success = "Successfully Removed Billing Address";
            BillingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).remove(JR.boxInteger(this.streetAddress.getId()));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "delete()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to remove Billing Address";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e);
            }
            return error;
        }
        }
    

        public virtual String set()
        {
        {
            String success = "Successfully Set Billing Address";
            BillingAddressesEntityFactory.getInstance().getInstance(this.weblisketSession.getUserName()).setDefault(this.streetAddress.getId());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "set()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to set billing Address";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "set()", e);
            }
            return error;
        }
        }
    }
}

