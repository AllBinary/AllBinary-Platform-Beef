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

    public class PaymentHelper : Table
    {
        public LogUtil logUtil;
        public WeblisketSession weblisketSession;
        public HttpServletRequest request;
        public String value;
        public Portion portion;

        public void jfields_PaymentHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_PaymentHelper();
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.weblisketSession = new WeblisketSession(hashMap, pageContext);
        this.portion = new Portion(hashMap);
        this.getFormData();
        }
    

        public void getFormData()
        {
        this.value = this.request.getParameter("VALUE");
        }
    

        public override String insert()
        {
        {
            String success = "Successfully Added Payment";
            PaymentEntity paymentEntity = PaymentEntityFactory.getInstance().getPaymentEntityInstance();
            PaymentInterface paymentInterface = PaymentFactory.getInstance(this.request);
            paymentEntity.add(this.weblisketSession.getUserName(), paymentInterface);
            paymentEntity.setDefault(this.weblisketSession.getUserName(), JR.boxInteger(paymentEntity.getLastId(this.weblisketSession.getUserName())));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "addPayment()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to add Payment";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "addPayment()", e);
            }
            return error;
        }
        }
    

        public virtual String select()
        {
        {
            String success = "Successfully Selected Payment";
            PaymentEntity paymentEntity = PaymentEntityFactory.getInstance().getPaymentEntityInstance();
            paymentEntity.setDefault(this.weblisketSession.getUserName(), JR.boxInteger(this.value));
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "selectPayment()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to select Payment";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "selectPayment()", e);
            }
            return error;
        }
        }
    

        public override String delete_()
        {
        {
            String success = "Successfully Removed Payment";
            PaymentEntity paymentEntity = PaymentEntityFactory.getInstance().getPaymentEntityInstance();
            paymentEntity.remove(this.weblisketSession.getUserName(), JR.boxInteger(this.value));
            PaymentInterface paymentInterface = paymentEntity.getDefault(this.weblisketSession.getUserName());
            if (paymentInterface == null)
            {
                paymentEntity.setDefault(this.weblisketSession.getUserName(), JR.boxInteger(paymentEntity.getLastId(this.weblisketSession.getUserName())));
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "removePayment()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to remove Payment";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "removePayment()", e);
            }
            return error;
        }
        }
    

        public override String drop()
        {
        {
            PaymentEntity paymentEntity = PaymentEntityFactory.getInstance().getPaymentEntityInstance();
            String success = paymentEntity.dropTable();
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
            PaymentEntity paymentEntity = PaymentEntityFactory.getInstance().getPaymentEntityInstance();
            String success = paymentEntity.createTable();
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
            String result = AbSqlTableUtil.getInstance().restoreTable(PaymentEntityFactory.getInstance().getPaymentEntityInstance(), this.portion);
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
            String result = AbSqlTableUtil.getInstance().backupTable(PaymentEntityFactory.getInstance().getPaymentEntityInstance());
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
    

        public override String update()
        {
        return this.commonStrings.NOT_IMPLEMENTED;
        }
    }
}

