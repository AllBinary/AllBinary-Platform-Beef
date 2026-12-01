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

    public class PaymentGatewayData
    {
        public String key;
        public const int32 CRYPTNUM = 5;
        public static PaymentGatewayData ID;
        public static PaymentGatewayData NAME;
        public static PaymentGatewayData VALUE;
        public static PaymentGatewayData PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE;
        public static PaymentGatewayData PAYMENTPROCESSORINTERFACEFACTORYINTERFACE;
        public static PaymentGatewayData MODE;
        public static PaymentGatewayData SERVERPROTOCOL;
        public static PaymentGatewayData SERVER;
        public static PaymentGatewayData SERVERPORT;
        public static PaymentGatewayData SERVERPATH;
        public static PaymentGatewayData TESTPROTOCOL;
        public static PaymentGatewayData TESTSERVER;
        public static PaymentGatewayData TESTPORT;
        public static PaymentGatewayData TESTPATH;
        public static PaymentGatewayData TIMEOUT;
        public static PaymentGatewayData PROXYPROTOCOL;
        public static PaymentGatewayData PROXYSERVER;
        public static PaymentGatewayData PROXYPATH;
        public static PaymentGatewayData PROXYUSERNAME;
        public static PaymentGatewayData PROXYPASSWORD;
        public static PaymentGatewayData PROXYPORT;
        public static PaymentGatewayData PROXYTIMEOUT;
        public static PaymentGatewayData SPECIAL1;
        public static PaymentGatewayData SPECIAL2;
        public static PaymentGatewayData SPECIAL3;
        public static PaymentGatewayData SPECIAL4;
        public static PaymentGatewayData SPECIAL5;
        public static PaymentGatewayData SPECIAL6;
        public static PaymentGatewayData SPECIAL7;
        public static PaymentGatewayData SPECIAL8;
        public static PaymentGatewayData SPECIAL9;

        static this()
        {
            PaymentGatewayData.ID = new PaymentGatewayData("PAYMENTGATEWAY_ID");
            PaymentGatewayData.NAME = new PaymentGatewayData("PAYMENTGATEWAY_NAME");
            PaymentGatewayData.VALUE = new PaymentGatewayData("PAYMENTGATEWAY_VALUE");
            PaymentGatewayData.PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE = new PaymentGatewayData("PAYMENTGATEWAY_PAYMENTTRANSACTIONINTERFACEFACTORYINTERFACE");
            PaymentGatewayData.PAYMENTPROCESSORINTERFACEFACTORYINTERFACE = new PaymentGatewayData("PAYMENTGATEWAY_PAYMENTPROCESSORINTERFACEFACTORYINTERFACE");
            PaymentGatewayData.MODE = new PaymentGatewayData("MODE");
            PaymentGatewayData.SERVERPROTOCOL = new PaymentGatewayData("SERVERPROTOCOL");
            PaymentGatewayData.SERVER = new PaymentGatewayData("SERVER");
            PaymentGatewayData.SERVERPORT = new PaymentGatewayData("SERVERPORT");
            PaymentGatewayData.SERVERPATH = new PaymentGatewayData("SERVERPATH");
            PaymentGatewayData.TESTPROTOCOL = new PaymentGatewayData("TESTSERVERPROTOCOL");
            PaymentGatewayData.TESTSERVER = new PaymentGatewayData("TESTSERVER");
            PaymentGatewayData.TESTPORT = new PaymentGatewayData("TESTPORT");
            PaymentGatewayData.TESTPATH = new PaymentGatewayData("TESTSERVERPATH");
            PaymentGatewayData.TIMEOUT = new PaymentGatewayData("TIMEOUT");
            PaymentGatewayData.PROXYPROTOCOL = new PaymentGatewayData("PROXYPROTOCOL");
            PaymentGatewayData.PROXYSERVER = new PaymentGatewayData("PROXYSERVER");
            PaymentGatewayData.PROXYPATH = new PaymentGatewayData("PROXYPATH");
            PaymentGatewayData.PROXYUSERNAME = new PaymentGatewayData("PROXYUSERNAME");
            PaymentGatewayData.PROXYPASSWORD = new PaymentGatewayData("PROXYPASSWORD");
            PaymentGatewayData.PROXYPORT = new PaymentGatewayData("PROXYPORT");
            PaymentGatewayData.PROXYTIMEOUT = new PaymentGatewayData("PROXYTIMEOUT");
            PaymentGatewayData.SPECIAL1 = new PaymentGatewayData("SPECIAL1");
            PaymentGatewayData.SPECIAL2 = new PaymentGatewayData("SPECIAL2");
            PaymentGatewayData.SPECIAL3 = new PaymentGatewayData("SPECIAL3");
            PaymentGatewayData.SPECIAL4 = new PaymentGatewayData("SPECIAL4");
            PaymentGatewayData.SPECIAL5 = new PaymentGatewayData("SPECIAL5");
            PaymentGatewayData.SPECIAL6 = new PaymentGatewayData("SPECIAL6");
            PaymentGatewayData.SPECIAL7 = new PaymentGatewayData("SPECIAL7");
            PaymentGatewayData.SPECIAL8 = new PaymentGatewayData("SPECIAL8");
            PaymentGatewayData.SPECIAL9 = new PaymentGatewayData("SPECIAL9");
        }
    

        public this(String value)
        {
        this.key = value;
        }
    

        public override String toString()
        {
        return this.key;
        }
    }
}

