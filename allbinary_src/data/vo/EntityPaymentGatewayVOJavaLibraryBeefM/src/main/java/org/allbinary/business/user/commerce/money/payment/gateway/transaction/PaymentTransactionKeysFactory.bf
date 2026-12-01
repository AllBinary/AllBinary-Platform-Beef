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

    public class PaymentTransactionKeysFactory
    {
        public PaymentTransactionKeys TRXTYPE;
        public PaymentTransactionKeys TENDER;
        public PaymentTransactionKeys ACCT;
        public PaymentTransactionKeys EXPDATE;
        public PaymentTransactionKeys AMT;
        public PaymentTransactionKeys AUTHCODE;
        public PaymentTransactionKeys MICR;
        public PaymentTransactionKeys CHECKNUM;
        public PaymentTransactionKeys NAME;
        public PaymentTransactionKeys STREET;
        public PaymentTransactionKeys CITY;
        public PaymentTransactionKeys STATE;
        public PaymentTransactionKeys ZIP;
        public PaymentTransactionKeys DL;
        public PaymentTransactionKeys EMAIL;
        public PaymentTransactionKeys COMMENT1;
        public PaymentTransactionKeys COMMENT2;
        public PaymentTransactionKeys ORIGID;
        public PaymentTransactionKeys PONUM;
        public PaymentTransactionKeys DESC;
        public PaymentTransactionKeys DESC1TO4;
        public PaymentTransactionKeys INVNUM;
        public PaymentTransactionKeys SHIPTOZIP;
        public PaymentTransactionKeys SWIPE;
        public PaymentTransactionKeys TAXAMT;
        public PaymentTransactionKeys COMMCARD;
        public PaymentTransactionKeys DUTYAMT;
        public PaymentTransactionKeys FRIEGHTAMT;
        public PaymentTransactionKeys ORDERDATE;
        public PaymentTransactionKeys TAXEXEMPT;
        public PaymentTransactionKeys COUNTRYCODE;
        public PaymentTransactionKeys CUSTCODE;
        public PaymentTransactionKeys CVV2;
        public PaymentTransactionKeys ABA;
        public PaymentTransactionKeys ACCTTYPE;
        public PaymentTransactionKeys DISCOUNT;
        public PaymentTransactionKeys FIRSTNAME;
        public PaymentTransactionKeys LASTNAME;
        public PaymentTransactionKeys SHIPFROMZIP;
        public PaymentTransactionKeys PRENOTE;
        public PaymentTransactionKeys CHKTYPE;
        public PaymentTransactionKeys DOB;
        public PaymentTransactionKeys PHONENUM;
        public PaymentTransactionKeys SS;
        public PaymentTransactionKeys COMPANYNAME;
        public PaymentTransactionKeys COUNTRY;
        public PaymentTransactionKeys FREIGHTAMT;
        public PaymentTransactionKeys SHIPTOCITY;
        public PaymentTransactionKeys SHIPTOFIRSTNAME;
        public PaymentTransactionKeys SHIPTOLASTNAME;
        public PaymentTransactionKeys SHIPTOSTATE;
        public PaymentTransactionKeys SHIPTOSTREET;
        public PaymentTransactionKeys SPECIAL1;
        public PaymentTransactionKeys SPECIAL2;
        public PaymentTransactionKeys SPECIAL3;
        public PaymentTransactionKeys PARTNER;
        public PaymentTransactionKeys VENDOR;
        public PaymentTransactionKeys USER;
        public PaymentTransactionKeys PWD;
        public PaymentTransactionKeys CHKNUM;
        public PaymentTransactionKeys AVSADDR;
        public PaymentTransactionKeys AVSZIP;
        public PaymentTransactionKeys PNREF;
        public PaymentTransactionKeys RESPMSG;
        public PaymentTransactionKeys RESULT;
        public PaymentTransactionKeys ORIGRESULT;
        public PaymentTransactionKeys STATUS;
        public PaymentTransactionKeys FRAUDCODE;
        public PaymentTransactionKeys FRAUDMSG;
        public PaymentTransactionKeys ERRCODE;
        public PaymentTransactionKeys SCORE;
        public PaymentTransactionKeys REASON1;
        public PaymentTransactionKeys REASON2;
        public PaymentTransactionKeys REASON3;
        public PaymentTransactionKeys EXCEPTION1;
        public PaymentTransactionKeys EXCEPTION2;
        public PaymentTransactionKeys EXCEPTION3;
        public PaymentTransactionKeys EXCEPTION4;
        public PaymentTransactionKeys EXCEPTION5;
        public PaymentTransactionKeys EXCEPTION6;
        public PaymentTransactionKeys EXCEPTION7;
        public static PaymentTransactionKeysFactory instance;

        static this()
        {
            PaymentTransactionKeysFactory.instance = new PaymentTransactionKeysFactory();
        }

        public this()
        {
            this.jfields_PaymentTransactionKeysFactory();
        }

        public void jfields_PaymentTransactionKeysFactory()
        {
            this.TRXTYPE = new PaymentTransactionKeys("TRXTYPE");
            this.TENDER = new PaymentTransactionKeys("TENDER");
            this.ACCT = new PaymentTransactionKeys("ACCT");
            this.EXPDATE = new PaymentTransactionKeys("EXPDATE");
            this.AMT = new PaymentTransactionKeys("AMT");
            this.AUTHCODE = new PaymentTransactionKeys("AUTHCODE");
            this.MICR = new PaymentTransactionKeys("MICR");
            this.CHECKNUM = new PaymentTransactionKeys("CHECKNUM");
            this.NAME = new PaymentTransactionKeys("NAME");
            this.STREET = new PaymentTransactionKeys("STREET");
            this.CITY = new PaymentTransactionKeys("CITY");
            this.STATE = new PaymentTransactionKeys("STATE");
            this.ZIP = new PaymentTransactionKeys("ZIP");
            this.DL = new PaymentTransactionKeys("DL");
            this.EMAIL = new PaymentTransactionKeys("EMAIL");
            this.COMMENT1 = new PaymentTransactionKeys("COMMENT1");
            this.COMMENT2 = new PaymentTransactionKeys("COMMENT2");
            this.ORIGID = new PaymentTransactionKeys("ORIGID");
            this.PONUM = new PaymentTransactionKeys("PONUM");
            this.DESC = new PaymentTransactionKeys("PaymentTransactionDESC");
            this.DESC1TO4 = new PaymentTransactionKeys("DESC1TO4");
            this.INVNUM = new PaymentTransactionKeys("INVNUM");
            this.SHIPTOZIP = new PaymentTransactionKeys("SHIPTOZIP");
            this.SWIPE = new PaymentTransactionKeys("SWIPE");
            this.TAXAMT = new PaymentTransactionKeys("TAXAMT");
            this.COMMCARD = new PaymentTransactionKeys("COMMCARD");
            this.DUTYAMT = new PaymentTransactionKeys("DUTYAMT");
            this.FRIEGHTAMT = new PaymentTransactionKeys("FRIEGHTAMT");
            this.ORDERDATE = new PaymentTransactionKeys("ORDERDATE");
            this.TAXEXEMPT = new PaymentTransactionKeys("TAXEXEMPT");
            this.COUNTRYCODE = new PaymentTransactionKeys("COUNTRYCODE");
            this.CUSTCODE = new PaymentTransactionKeys("CUSTCODE");
            this.CVV2 = new PaymentTransactionKeys("CVV2");
            this.ABA = new PaymentTransactionKeys("ABA");
            this.ACCTTYPE = new PaymentTransactionKeys("ACCTTYPE");
            this.DISCOUNT = new PaymentTransactionKeys("DISCOUNT");
            this.FIRSTNAME = new PaymentTransactionKeys("FIRSTNAME");
            this.LASTNAME = new PaymentTransactionKeys("LASNAME");
            this.SHIPFROMZIP = new PaymentTransactionKeys("SHIPFROMZIP");
            this.PRENOTE = new PaymentTransactionKeys("PRENOTE");
            this.CHKTYPE = new PaymentTransactionKeys("CHKTYPE");
            this.DOB = new PaymentTransactionKeys("DOB");
            this.PHONENUM = new PaymentTransactionKeys("PHONENUM");
            this.SS = new PaymentTransactionKeys("SS");
            this.COMPANYNAME = new PaymentTransactionKeys("COMPANYNAME");
            this.COUNTRY = new PaymentTransactionKeys("COUNTRY");
            this.FREIGHTAMT = new PaymentTransactionKeys("FREIGHTAMT");
            this.SHIPTOCITY = new PaymentTransactionKeys("SHIPTOCITY");
            this.SHIPTOFIRSTNAME = new PaymentTransactionKeys("SHIPTOFIRSTNAME");
            this.SHIPTOLASTNAME = new PaymentTransactionKeys("SHIPTOLASTNAME");
            this.SHIPTOSTATE = new PaymentTransactionKeys("SHIPTOSTATE");
            this.SHIPTOSTREET = new PaymentTransactionKeys("SHIPTOSTREET");
            this.SPECIAL1 = new PaymentTransactionKeys("SPECIAL1");
            this.SPECIAL2 = new PaymentTransactionKeys("SPECIAL2");
            this.SPECIAL3 = new PaymentTransactionKeys("SPECIAL3");
            this.PARTNER = new PaymentTransactionKeys("PARTNER");
            this.VENDOR = new PaymentTransactionKeys("VENDOR");
            this.USER = new PaymentTransactionKeys("USER");
            this.PWD = new PaymentTransactionKeys("PWD");
            this.CHKNUM = new PaymentTransactionKeys("CHKNUM");
            this.AVSADDR = new PaymentTransactionKeys("AVSADDR");
            this.AVSZIP = new PaymentTransactionKeys("AVSZIP");
            this.PNREF = new PaymentTransactionKeys("PNREF");
            this.RESPMSG = new PaymentTransactionKeys("RESPMSG");
            this.RESULT = new PaymentTransactionKeys("RESULT");
            this.ORIGRESULT = new PaymentTransactionKeys("ORIGRESULT");
            this.STATUS = new PaymentTransactionKeys("STATUS");
            this.FRAUDCODE = new PaymentTransactionKeys("FRAUDCODE");
            this.FRAUDMSG = new PaymentTransactionKeys("FRAUDMSG");
            this.ERRCODE = new PaymentTransactionKeys("ERRCODE");
            this.SCORE = new PaymentTransactionKeys("SCORE");
            this.REASON1 = new PaymentTransactionKeys("REASON1");
            this.REASON2 = new PaymentTransactionKeys("REASON2");
            this.REASON3 = new PaymentTransactionKeys("REASON3");
            this.EXCEPTION1 = new PaymentTransactionKeys("EXCEPTION1");
            this.EXCEPTION2 = new PaymentTransactionKeys("EXCEPTION2");
            this.EXCEPTION3 = new PaymentTransactionKeys("EXCEPTION3");
            this.EXCEPTION4 = new PaymentTransactionKeys("EXCEPTION4");
            this.EXCEPTION5 = new PaymentTransactionKeys("EXCEPTION5");
            this.EXCEPTION6 = new PaymentTransactionKeys("EXCEPTION6");
            this.EXCEPTION7 = new PaymentTransactionKeys("EXCEPTION7");
        }
    

        public static PaymentTransactionKeysFactory getInstance()
        {
        return PaymentTransactionKeysFactory.instance;
        }
    }
}

