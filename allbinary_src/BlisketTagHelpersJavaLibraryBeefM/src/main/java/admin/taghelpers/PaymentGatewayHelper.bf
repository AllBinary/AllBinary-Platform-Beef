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

    public class PaymentGatewayHelper : BasicTable
    {
        public LogUtil logUtil;
        public WeblisketSession weblisketSession;
        public HttpServletRequest httpServletRequest;
        public Portion portion;

        public void jfields_PaymentGatewayHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_PaymentGatewayHelper();
        {
            this.weblisketSession = new WeblisketSession(hashMap, pageContext);
            this.httpServletRequest = ((HttpServletRequest)(Object)(pageContext.getRequest()));
            this.portion = new Portion(hashMap);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PAYMENTERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public virtual String insert()
        {
        {
            PaymentGatewayInterface paymentGatewayInterface = new PaymentGatewayInterfaceFactory().getInstance(this.httpServletRequest);
            paymentGatewayInterface.setStoreName(this.weblisketSession.getStoreName());
            PaymentGatewayEntityFactory.getInstance().add(paymentGatewayInterface);
            String success = "Successfully Added New Payment Gateway";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "insert()");
            }
            return JR.cat(JR.str(success), "<br/>");
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to add";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "add()", e);
            }
            return JR.cat(JR.cat(JR.cat(JR.cat(JR.str(error), "<br>"), "Exception: "), JR.str(e)), "<br>");
        }
        }
    

        public virtual String update()
        {
        {
            PaymentGatewayInterface paymentGatewayInterface = new PaymentGatewayInterfaceFactory().getInstance(this.httpServletRequest);
            paymentGatewayInterface.setStoreName(this.weblisketSession.getStoreName());
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Gateway Name: ");
                stringBuffer.append_(paymentGatewayInterface.getName());
                stringBuffer.append_(" HashMap=");
                stringBuffer.append_(JR.toString(paymentGatewayInterface.toHashMap(true)));
                this.logUtil.putF(JR.toString(stringBuffer), this, "update()");
            }
            PaymentGatewayEntityFactory.getInstance().update(paymentGatewayInterface);
            String success = "Successfully Updated Payment Gateway information";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "update()");
            }
            return JR.cat(JR.str(success), "<br/>");
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to update payment gateway information";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return JR.cat(JR.cat(JR.cat(JR.cat(JR.str(error), "<br/>"), "Exception: "), JR.str(e)), "<br/>");
        }
        }
    

        public virtual String delete_()
        {
        {
            PaymentGatewayInterface paymentGatewayInterface = new PaymentGatewayInterfaceFactory().getInstance(this.httpServletRequest);
            paymentGatewayInterface.setStoreName(this.weblisketSession.getStoreName());
            String storeName = paymentGatewayInterface.getStoreName();
            String gatewayName = paymentGatewayInterface.getName();
            PaymentGatewayEntityFactory.getInstance().remove(storeName, BasicPaymentTypeUtil.getInstance().get(gatewayName));
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Successfully Removed payment gateway where store name=");
            stringBuffer.append_(storeName);
            stringBuffer.append_(" and gateway name=");
            stringBuffer.append_(gatewayName);
            String success = JR.toString(stringBuffer);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "delete()");
            }
            return JR.cat(JR.str(success), "<br/>");
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to remove payment gateway from table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "remove()", e);
            }
            return JR.cat(JR.cat(JR.cat(JR.cat(JR.str(error), "<br/>"), "Exception: "), JR.str(e)), "<br>");
        }
        }
    

        public override String drop()
        {
        {
            String success = PaymentGatewayEntityFactory.getInstance().dropTable();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, this.commonStrings.DROP);
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to drop payment transaction result table";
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
            String success = PaymentGatewayEntityFactory.getInstance().createTable();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "create()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to create payment transaction result table";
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
            String result = AbSqlTableUtil.getInstance().restoreTable(PaymentGatewayEntityFactory.getInstance(), this.portion);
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
            String success = "Restore Successful";
            String result = AbSqlTableUtil.getInstance().backupTable(PaymentGatewayEntityFactory.getInstance());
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
    }
}

