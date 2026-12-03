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

    public class PaymentGateway : PaymentGatewayInterface
    {
        public String storeName;
        public String name;
        public String enable;
        public String paymentMethod;
        public String mode;
        public String testProtocol;
        public String testServer;
        public String testPort;
        public String testPath;
        public String serverProtocol;
        public String server;
        public String serverPort;
        public String serverPath;
        public String timeout;
        public String userName;
        public String password;
        public String proxyProtocol;
        public String proxyServer;
        public String proxyPort;
        public String proxyPath;
        public String proxyUserName;
        public String proxyPassword;
        public String proxyTimeout;
        public String special1;
        public String special2;
        public String special3;
        public String special4;
        public String special5;
        public String special6;
        public String special7;
        public String special8;
        public String special9;
        public String lastModified;
        public String timeEntered;
    

        public this(HashMap hashMap)
        {
        this.getFormData(hashMap);
        }
    

        public virtual void getFormData(HashMap hashMap)
        {
        StringUtil stringUtil = StringUtil.getInstance();
        String empty = stringUtil.EMPTY_STRING;
        this.storeName = ((String)(Object)(hashMap.get(JR.toString(StoreFrontData.getInstance().NAME))));
        this.name = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.NAME))));
        this.enable = stringUtil.getNonNull(((String)(Object)(hashMap.get(JString.toString(EntryData.getInstance().ENABLE)))));
        this.paymentMethod = stringUtil.getNonNull(((String)(Object)(hashMap.get(JString.toString(PaymentData.METHOD)))));
        this.mode = stringUtil.getNonNull(((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.MODE)))));
        this.testProtocol = stringUtil.getNonNull(((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.TESTPROTOCOL)))));
        this.testServer = stringUtil.getNonNull(((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.TESTSERVER)))));
        this.testPort = stringUtil.getNonNull(((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.TESTPORT)))));
        this.testPath = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.TESTPATH))));
        if (this.testPath == null)
        {
            this.testPath = empty;
        }
        this.serverProtocol = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.SERVERPROTOCOL))));
        if (this.serverProtocol == null)
        {
            this.serverProtocol = empty;
        }
        this.server = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.SERVER))));
        if (this.server == null)
        {
            this.server = empty;
        }
        this.serverPort = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.SERVERPORT))));
        if (this.serverPort == null)
        {
            this.serverPort = empty;
        }
        this.serverPath = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.SERVERPATH))));
        if (this.serverPath == null)
        {
            this.serverPath = empty;
        }
        this.userName = ((String)(Object)(hashMap.get(JString.toString(UserData.USERNAME))));
        if (this.userName == null)
        {
            this.userName = empty;
        }
        this.password = ((String)(Object)(hashMap.get(JString.toString(UserData.PASSWORD))));
        if (this.password == null)
        {
            this.password = empty;
        }
        this.timeout = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.TIMEOUT))));
        if (this.timeout == null)
        {
            this.timeout = empty;
        }
        this.proxyProtocol = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.PROXYPROTOCOL))));
        if (this.proxyProtocol == null)
        {
            this.proxyProtocol = empty;
        }
        this.proxyServer = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.PROXYSERVER))));
        if (this.proxyServer == null)
        {
            this.proxyServer = empty;
        }
        this.proxyPort = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.PROXYPORT))));
        if (this.proxyPort == null)
        {
            this.proxyPort = empty;
        }
        this.proxyPath = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.PROXYPATH))));
        if (this.proxyPath == null)
        {
            this.proxyPath = empty;
        }
        this.proxyUserName = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.PROXYUSERNAME))));
        if (this.proxyUserName == null)
        {
            this.proxyUserName = empty;
        }
        this.proxyPassword = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.PROXYPASSWORD))));
        if (this.proxyPassword == null)
        {
            this.proxyPassword = empty;
        }
        this.proxyTimeout = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.PROXYTIMEOUT))));
        if (this.proxyTimeout == null)
        {
            this.proxyTimeout = empty;
        }
        this.special1 = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.SPECIAL1))));
        if (this.special1 == null)
        {
            this.special1 = empty;
        }
        this.special2 = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.SPECIAL2))));
        if (this.special2 == null)
        {
            this.special2 = empty;
        }
        this.special3 = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.SPECIAL3))));
        if (this.special3 == null)
        {
            this.special3 = empty;
        }
        this.special4 = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.SPECIAL4))));
        if (this.special4 == null)
        {
            this.special4 = empty;
        }
        this.special5 = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.SPECIAL5))));
        if (this.special5 == null)
        {
            this.special5 = empty;
        }
        this.special6 = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.SPECIAL6))));
        if (this.special6 == null)
        {
            this.special6 = empty;
        }
        this.special7 = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.SPECIAL7))));
        if (this.special7 == null)
        {
            this.special7 = empty;
        }
        this.special8 = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.SPECIAL8))));
        if (this.special8 == null)
        {
            this.special8 = empty;
        }
        this.special9 = ((String)(Object)(hashMap.get(JR.toString(PaymentGatewayData.SPECIAL9))));
        if (this.special9 == null)
        {
            this.special9 = empty;
        }
        this.lastModified = ((String)(Object)(hashMap.get(JString.toString(EntryData.getInstance().LASTMODIFIED))));
        if (this.lastModified == null)
        {
            this.lastModified = empty;
        }
        this.timeEntered = ((String)(Object)(hashMap.get(JString.toString(EntryData.getInstance().TIMECREATED))));
        if (this.timeEntered == null)
        {
            this.timeEntered = empty;
        }
        }
    

        public virtual String getStoreName()
        {
        return this.storeName;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getEnable()
        {
        return this.enable;
        }
    

        public virtual String getPaymentMethod()
        {
        return this.paymentMethod;
        }
    

        public virtual String getMode()
        {
        return this.mode;
        }
    

        public virtual String getTestProtocol()
        {
        return this.testProtocol;
        }
    

        public virtual String getTestServer()
        {
        return this.testServer;
        }
    

        public virtual String getTestPort()
        {
        return this.testPort;
        }
    

        public virtual String getTestPath()
        {
        return this.testPath;
        }
    

        public virtual String getServerProtocol()
        {
        return this.serverProtocol;
        }
    

        public virtual String getServer()
        {
        return this.server;
        }
    

        public virtual String getServerPort()
        {
        return this.serverPort;
        }
    

        public virtual String getServerPath()
        {
        return this.serverPath;
        }
    

        public virtual String getUserName()
        {
        return this.userName;
        }
    

        public virtual String getPassword()
        {
        return this.password;
        }
    

        public virtual String getProxyProtocol()
        {
        return this.proxyProtocol;
        }
    

        public virtual String getProxyServer()
        {
        return this.proxyServer;
        }
    

        public virtual String getProxyPath()
        {
        return this.proxyPath;
        }
    

        public virtual String getProxyPort()
        {
        return this.proxyPort;
        }
    

        public virtual String getProxyUserName()
        {
        return this.proxyUserName;
        }
    

        public virtual String getProxyPassword()
        {
        return this.proxyPassword;
        }
    

        public virtual String getTimeout()
        {
        return this.timeout;
        }
    

        public virtual String getProxyTimeout()
        {
        return this.proxyTimeout;
        }
    

        public virtual String getSpecial1()
        {
        return this.special1;
        }
    

        public virtual String getSpecial2()
        {
        return this.special2;
        }
    

        public virtual String getSpecial3()
        {
        return this.special3;
        }
    

        public virtual String getSpecial4()
        {
        return this.special4;
        }
    

        public virtual String getSpecial5()
        {
        return this.special5;
        }
    

        public virtual String getSpecial6()
        {
        return this.special6;
        }
    

        public virtual String getSpecial7()
        {
        return this.special7;
        }
    

        public virtual String getSpecial8()
        {
        return this.special8;
        }
    

        public virtual String getSpecial9()
        {
        return this.special9;
        }
    

        public virtual String getLastModified()
        {
        return this.lastModified;
        }
    

        public virtual String getTimeEntered()
        {
        return this.timeEntered;
        }
    

        public virtual void setEnable(String value)
        {
        this.enable = value;
        }
    

        public virtual void setStoreName(String value)
        {
        this.storeName = value;
        }
    

        public virtual void setName(String value)
        {
        this.name = value;
        }
    

        public virtual void setPaymentMethod(String value)
        {
        this.paymentMethod = value;
        }
    

        public virtual void setMode(String value)
        {
        this.mode = value;
        }
    

        public virtual void setTestProtocol(String value)
        {
        this.testProtocol = value;
        }
    

        public virtual void setTestServer(String value)
        {
        this.testServer = value;
        }
    

        public virtual void setTestPort(String value)
        {
        this.testPort = value;
        }
    

        public virtual void setTestPath(String value)
        {
        this.testPath = value;
        }
    

        public virtual void setServerProtocol(String value)
        {
        this.serverProtocol = value;
        }
    

        public virtual void setServer(String value)
        {
        this.server = value;
        }
    

        public virtual void setServerPort(String value)
        {
        this.serverPort = value;
        }
    

        public virtual void setServerPath(String value)
        {
        this.serverPath = value;
        }
    

        public virtual void setTimeout(String value)
        {
        this.timeout = value;
        }
    

        public virtual void setUserName(String value)
        {
        this.userName = value;
        }
    

        public virtual void setPassword(String value)
        {
        this.password = value;
        }
    

        public virtual void setProxyProtocol(String value)
        {
        this.proxyProtocol = value;
        }
    

        public virtual void setProxyServer(String value)
        {
        this.proxyServer = value;
        }
    

        public virtual void setProxyPort(String value)
        {
        this.proxyPort = value;
        }
    

        public virtual void setProxyPath(String value)
        {
        this.proxyPath = value;
        }
    

        public virtual void setProxyUserName(String value)
        {
        this.proxyUserName = value;
        }
    

        public virtual void setProxyPassword(String value)
        {
        this.proxyPassword = value;
        }
    

        public virtual void setProxyTimeout(String value)
        {
        this.proxyTimeout = value;
        }
    

        public virtual void setSpecial1(String value)
        {
        this.special1 = value;
        }
    

        public virtual void setSpecial2(String value)
        {
        this.special2 = value;
        }
    

        public virtual void setSpecial3(String value)
        {
        this.special3 = value;
        }
    

        public virtual void setSpecial4(String value)
        {
        this.special4 = value;
        }
    

        public virtual void setSpecial5(String value)
        {
        this.special5 = value;
        }
    

        public virtual void setSpecial6(String value)
        {
        this.special6 = value;
        }
    

        public virtual void setSpecial7(String value)
        {
        this.special7 = value;
        }
    

        public virtual void setSpecial8(String value)
        {
        this.special8 = value;
        }
    

        public virtual void setSpecial9(String value)
        {
        this.special9 = value;
        }
    

        public virtual void setLastModified(String value)
        {
        this.lastModified = value;
        }
    

        public virtual void setTimeEntered(String value)
        {
        this.timeEntered = value;
        }
    

        public virtual HashMap toHashMap()
        {
        return this.toHashMap(true);
        }
    

        public virtual HashMap toHashMap(bool isEncrypted)
        {
        HashMap paymentGatewayHashMap = StdUtil.getInstance().createHashMap();
        paymentGatewayHashMap.put(EntryData.getInstance().ENABLE, this.enable);
        paymentGatewayHashMap.put(JR.toString(StoreFrontData.getInstance().NAME), this.storeName);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.NAME), this.getName());
        paymentGatewayHashMap.put(JString.toString(PaymentData.METHOD), this.paymentMethod);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.MODE), this.mode);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.TESTPROTOCOL), this.testProtocol);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.TESTSERVER), this.testServer);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.TESTPORT), this.testPort);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.TESTPATH), this.testPath);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SERVERPROTOCOL), this.serverProtocol);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SERVER), this.server);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SERVERPORT), this.serverPort);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SERVERPATH), this.serverPath);
        if (isEncrypted)
        {
            SuperCrypt superCrypt = new SuperCrypt(PaymentGatewayData.CRYPTNUM);
            paymentGatewayHashMap.put(JString.toString(UserData.USERNAME), superCrypt.encrypt(this.userName));
            paymentGatewayHashMap.put(JString.toString(UserData.PASSWORD), superCrypt.encrypt(this.password));
        }
        else
        {
            paymentGatewayHashMap.put(JString.toString(UserData.USERNAME), this.userName);
            paymentGatewayHashMap.put(JString.toString(UserData.PASSWORD), this.password);
        }
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.TIMEOUT), this.timeout);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.PROXYPROTOCOL), this.proxyProtocol);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.PROXYSERVER), this.proxyServer);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.PROXYPORT), this.proxyPort);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.PROXYPATH), this.proxyPath);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.PROXYUSERNAME), this.proxyUserName);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.PROXYPASSWORD), this.proxyPassword);
        paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.PROXYTIMEOUT), this.proxyTimeout);
        if (isEncrypted)
        {
            SuperCrypt superCrypt = new SuperCrypt(PaymentGatewayData.CRYPTNUM);
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL1), superCrypt.encrypt(this.special1));
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL2), superCrypt.encrypt(this.special2));
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL3), superCrypt.encrypt(this.special3));
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL4), superCrypt.encrypt(this.special4));
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL5), superCrypt.encrypt(this.special5));
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL6), superCrypt.encrypt(this.special6));
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL7), superCrypt.encrypt(this.special7));
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL8), superCrypt.encrypt(this.special8));
        }
        else
        {
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL1), this.special1);
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL2), this.special2);
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL3), this.special3);
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL4), this.special4);
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL5), this.special5);
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL6), this.special6);
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL7), this.special7);
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL8), this.special8);
            paymentGatewayHashMap.put(JR.toString(PaymentGatewayData.SPECIAL9), this.special9);
        }
        paymentGatewayHashMap.put(JString.toString(EntryData.getInstance().LASTMODIFIED), this.lastModified);
        return paymentGatewayHashMap;
        }
    

        public virtual BasicArrayList toVector()
        {
        return this.toVector(true);
        }
    

        public virtual BasicArrayList toVector(bool isEncrypted)
        {
        BasicArrayList updateVector = new BasicArrayListD();
        updateVector.add(this.enable);
        updateVector.add(this.storeName);
        updateVector.add(this.getName());
        updateVector.add(this.paymentMethod);
        updateVector.add(this.mode);
        updateVector.add(this.testProtocol);
        updateVector.add(this.testServer);
        updateVector.add(this.testPort);
        updateVector.add(this.testPath);
        updateVector.add(this.serverProtocol);
        updateVector.add(this.server);
        updateVector.add(this.serverPort);
        updateVector.add(this.serverPath);
        if (isEncrypted)
        {
            SuperCrypt superCrypt = new SuperCrypt(PaymentGatewayData.CRYPTNUM);
            updateVector.add(superCrypt.encrypt(this.userName));
            updateVector.add(superCrypt.encrypt(this.password));
        }
        else
        {
            updateVector.add(this.userName);
            updateVector.add(this.password);
        }
        updateVector.add(this.timeout);
        updateVector.add(this.proxyProtocol);
        updateVector.add(this.proxyServer);
        updateVector.add(this.proxyPort);
        updateVector.add(this.proxyPath);
        updateVector.add(this.proxyUserName);
        updateVector.add(this.proxyPassword);
        updateVector.add(this.proxyTimeout);
        if (isEncrypted)
        {
            SuperCrypt superCrypt = new SuperCrypt(PaymentGatewayData.CRYPTNUM);
            updateVector.add(superCrypt.encrypt(this.special1));
            updateVector.add(superCrypt.encrypt(this.special2));
            updateVector.add(superCrypt.encrypt(this.special3));
            updateVector.add(superCrypt.encrypt(this.special4));
            updateVector.add(superCrypt.encrypt(this.special5));
            updateVector.add(superCrypt.encrypt(this.special6));
            updateVector.add(superCrypt.encrypt(this.special7));
            updateVector.add(superCrypt.encrypt(this.special8));
            updateVector.add(superCrypt.encrypt(this.special9));
        }
        else
        {
            updateVector.add(this.special1);
            updateVector.add(this.special2);
            updateVector.add(this.special3);
            updateVector.add(this.special4);
            updateVector.add(this.special5);
            updateVector.add(this.special6);
            updateVector.add(this.special7);
            updateVector.add(this.special8);
            updateVector.add(this.special9);
        }
        return updateVector;
        }
    

        public virtual Object getKey()
        {
        return ((Object)(new PaymentGatewayPrimaryKey(this.getStoreName(), this.getName())));
        }
    }
}

