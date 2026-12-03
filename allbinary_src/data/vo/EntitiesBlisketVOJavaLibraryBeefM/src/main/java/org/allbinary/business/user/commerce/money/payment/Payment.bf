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

    public class Payment : PaymentInterface, DomNodeInterface
    {
        public String name;
        public String expiration;
        public String encryption;
        public String number;
        public String id;
        public String type;
        public String tenderType;
        public String transactionType;
        public String aba;
        public String account;
        public String accountType;
        public String authorizationCode;
        public String checkNumber;
        public String checkType;
        public String driversLicense;
        public String magneticInkCheckReader;
        public bool isDefault;

        public void jfields_Payment()
        {
            this.isDefault = false;
        }
    

        public this(HashMap payment)
        {
            this.jfields_Payment();
        this.name = ((String)(Object)(payment.get(PaymentData.NAME)));
        this.type = ((String)(Object)(payment.get(PaymentData.TYPE)));
        this.expiration = ((String)(Object)(payment.get(PaymentData.EXPIRATION)));
        this.encryption = ((String)(Object)(payment.get(EntryData.getInstance().ENCRYPTION)));
        this.number = ((String)(Object)(new SuperCrypt(JR.intValue(JR.boxInteger(this.encryption))).decrypt(((String)(Object)(payment.get(PaymentData.NUMBER))))));
        this.id = ((String)(Object)(payment.get(PaymentData.ID)));
        String def = ((String)(Object)(payment.get(EntryData.getInstance().DEFAULT)));
        if ((def != null) && (JString.compareTo(def, EntryData.getInstance().DEFAULT) == 0))
        {
            this.isDefault = true;
        }
        else
        {
            this.isDefault = false;
        }
        this.tenderType = ((String)(Object)(payment.get(PaymentData.TENDERTYPE)));
        this.transactionType = ((String)(Object)(payment.get(PaymentData.TRANSACTIONTYPE)));
        this.aba = ((String)(Object)(payment.get(PaymentData.ABA)));
        this.account = ((String)(Object)(payment.get(PaymentData.ACCOUNT)));
        this.accountType = ((String)(Object)(payment.get(PaymentData.ACCOUNTTYPE)));
        this.authorizationCode = ((String)(Object)(payment.get(PaymentData.AUTHORIZATIONCODE)));
        this.checkNumber = ((String)(Object)(payment.get(PaymentData.CHECKNUMBER)));
        this.checkType = ((String)(Object)(payment.get(PaymentData.CHECKTYPE)));
        this.driversLicense = ((String)(Object)(payment.get(PaymentData.DRIVERSLICENSE)));
        this.magneticInkCheckReader = ((String)(Object)(payment.get(PaymentData.MAGNETICINKCHECKREADER)));
        }
    

        public this(ServletRequest request)
        {
            this.jfields_Payment();
        this.name = request.getParameter(PaymentData.NAME);
        this.type = request.getParameter(PaymentData.TYPE);
        this.expiration = request.getParameter(PaymentData.EXPIRATION);
        this.number = request.getParameter(PaymentData.NUMBER);
        this.tenderType = request.getParameter(PaymentData.TENDERTYPE);
        this.transactionType = request.getParameter(PaymentData.TRANSACTIONTYPE);
        this.aba = request.getParameter(PaymentData.ABA);
        this.account = request.getParameter(PaymentData.ACCOUNT);
        this.accountType = request.getParameter(PaymentData.ACCOUNTTYPE);
        this.authorizationCode = request.getParameter(PaymentData.AUTHORIZATIONCODE);
        this.checkNumber = request.getParameter(PaymentData.CHECKNUMBER);
        this.checkType = request.getParameter(PaymentData.CHECKTYPE);
        this.driversLicense = request.getParameter(PaymentData.DRIVERSLICENSE);
        this.magneticInkCheckReader = request.getParameter(PaymentData.MAGNETICINKCHECKREADER);
        }
    

        public this()
        {
            this.jfields_Payment();
        }
    

        public virtual Object isValid()
        {
        StringUtil stringUtil = StringUtil.getInstance();
        Object aFalse = false;
        if ((this.name == null) || (JString.compareTo(this.name, stringUtil.EMPTY_STRING) == 0))
        {
            return aFalse;
        }
        if ((this.type == null) || (JString.compareTo(this.type, stringUtil.EMPTY_STRING) == 0))
        {
            return aFalse;
        }
        if ((this.expiration == null) || (JString.compareTo(this.expiration, stringUtil.EMPTY_STRING) == 0))
        {
            return aFalse;
        }
        if ((this.number == null) || (JString.compareTo(this.number, stringUtil.EMPTY_STRING) == 0))
        {
            return aFalse;
        }
        if (JString.length(this.number) > CreditCardType.MAXLEN)
        {
            return aFalse;
        }
        return true;
        }
    

        public virtual void setTenderType(String value)
        {
        this.tenderType = value;
        }
    

        public virtual void setTransactionType(String value)
        {
        this.transactionType = value;
        }
    

        public virtual void setAuthorizationCode(String value)
        {
        this.authorizationCode = value;
        }
    

        public virtual void setCheckType(String value)
        {
        this.checkType = value;
        }
    

        public virtual void setCheckNumber(String value)
        {
        this.checkNumber = value;
        }
    

        public virtual void setDriversLicense(String value)
        {
        this.driversLicense = value;
        }
    

        public virtual void setMagneticInkCheckReader(String value)
        {
        this.magneticInkCheckReader = value;
        }
    

        public virtual void setAba(String value)
        {
        this.aba = value;
        }
    

        public virtual void setAccountType(String value)
        {
        this.accountType = value;
        }
    

        public virtual void setName(String value)
        {
        this.name = value;
        }
    

        public virtual void setType(String value)
        {
        this.type = value;
        }
    

        public virtual void setExpiration(String value)
        {
        this.expiration = value;
        }
    

        public virtual void setNumber(String value)
        {
        this.number = value;
        }
    

        public virtual String getId()
        {
        return this.id;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getType()
        {
        return this.type;
        }
    

        public virtual String getExpiration()
        {
        return this.expiration;
        }
    

        public virtual String getEncryption()
        {
        return this.encryption;
        }
    

        public virtual String getNumber()
        {
        return this.number;
        }
    

        public virtual String getTenderType()
        {
        return this.tenderType;
        }
    

        public virtual String getTransactionType()
        {
        return this.transactionType;
        }
    

        public virtual String getAba()
        {
        return this.aba;
        }
    

        public virtual String getAccount()
        {
        return this.account;
        }
    

        public virtual String getAccountType()
        {
        return this.accountType;
        }
    

        public virtual String getAuthorizationCode()
        {
        return this.authorizationCode;
        }
    

        public virtual String getCheckNumber()
        {
        return this.checkNumber;
        }
    

        public virtual String getCheckType()
        {
        return this.checkType;
        }
    

        public virtual String getDriversLicense()
        {
        return this.driversLicense;
        }
    

        public virtual String getMagneticInkCheckReader()
        {
        return this.magneticInkCheckReader;
        }
    

        public virtual String getLastFour()
        {
        if ((JString.length(this.number) > PaymentData.MIN) && (JString.length(this.number) <= PaymentData.MAX))
        {
            return JString.substring(this.number, JString.length(this.number) - 4);
        }
        else
        {
            return "Invalid #";
        }
        }
    

        public virtual bool isDefault()
        {
        return this.isDefault;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(PaymentData.NAME, this.name);
        hashMap.put(PaymentData.TYPE, this.type);
        hashMap.put(PaymentData.EXPIRATION, this.expiration);
        hashMap.put(PaymentData.NUMBER, this.getLastFour());
        hashMap.put(PaymentData.TENDERTYPE, this.tenderType);
        hashMap.put(PaymentData.TRANSACTIONTYPE, this.transactionType);
        hashMap.put(PaymentData.ABA, this.aba);
        hashMap.put(PaymentData.ACCOUNT, this.account);
        hashMap.put(PaymentData.ACCOUNTTYPE, this.accountType);
        hashMap.put(PaymentData.AUTHORIZATIONCODE, this.authorizationCode);
        hashMap.put(PaymentData.CHECKNUMBER, this.checkNumber);
        hashMap.put(PaymentData.DRIVERSLICENSE, this.driversLicense);
        hashMap.put(PaymentData.MAGNETICINKCHECKREADER, this.magneticInkCheckReader);
        if (this.isDefault)
        {
            hashMap.put(EntryData.getInstance().DEFAULT, EntryData.getInstance().DEFAULT);
        }
        else
        {
            hashMap.put(EntryData.getInstance().DEFAULT, StringUtil.getInstance().EMPTY_STRING);
        }
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        HashMap hashMap = this.toHashMap();
        Node node = ModDomHelper.createNameValueNodes(document, PaymentData.PAYMENT, hashMap);
        return node;
        }
    

        public virtual Document toXmlDoc()
        {
        return null;
        }
    

        public virtual String view()
        {
        return null;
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
        return null;
        }
    }
}

