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

    public class LicenseClientAndServerTest
    {
        public LogUtil logUtil;
        public BasicArrayList vector;

        public void jfields_LicenseClientAndServerTest()
        {
            this.logUtil = LogUtil.getInstance();
            this.vector = new BasicArrayListD();
        }
    

        public this(String[] options)
        {
            this.jfields_LicenseClientAndServerTest();
        LicenseInitInfoUtil.getInstance().setFilePath(JR.cat(JR.str(PrintLicenseInitInfo.PATH), JR.str(PATH_GLOBALS.getInstance().INIT_PATH)));
        for (int32 index = 1; index < ((int32)options.Count); index++)
        {
            this.vector.add(options[index]);
        }
        if (((int32)options.Count) < 2)
        {
            File file = new File(JR.cat(JR.str(PrintLicenseInitInfo.PATH), "testlicenseservers.txt"));
            FileReader reader = new FileReader(file);
            LineNumberReader lineNumberReader = new LineNumberReader(reader);
            while (lineNumberReader.ready())
            {
                this.vector.add(lineNumberReader.readLine());
            }
        }
        }
    

        public virtual void test()
        {
        StringMaker stringBuffer = new StringMaker();
        {
            BasicArrayList list = new BasicArrayListD();
            String TESTING = "Testing with new licence:<br/>";
            String PROCESSING = "Processing: <br/>";
            String END = "<br/>End<br/>";
            String RESULT = "Test Result: ";
            int32 size = this.vector.size();
            for (int32 index = 0; index < size; index++)
            {
                stringBuffer.append_(TESTING);
                String serverName = ((String)(Object)(this.vector.get(index)));
                {
                    LicenseInitInfo licenseInitInfo = new LicenseInitInfo();
                    licenseInitInfo.addServer(serverName);
                    LicenseInitInfoUtil.getInstance().write(licenseInitInfo);
                    AbeClientInformationInterface abeClientInformation = AbeClientInformationInterfaceFactory.getInstance();
                    XmlRpcAbeLicenseRetrievalClient xmlRpcAbeLicenseClient = new XmlRpcAbeLicenseRetrievalClient(abeClientInformation);
                    AbeLicenseInterface abeLicenseInterface = ((AbeLicenseInterface)(Object)(xmlRpcAbeLicenseClient.get(null)));
                    if (abeLicenseInterface != null)
                    {
                        stringBuffer.append_(PROCESSING);
                        stringBuffer.append_(JR.toString(abeLicenseInterface));
                    }
                    stringBuffer.append_(END);
                    this.logUtil.putF(JR.cat(JR.str(RESULT), JR.str(JR.toString(stringBuffer))), this, "test");
                    stringBuffer.delete_(0, stringBuffer.length());
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    list.add(serverName);
                    this.logUtil.put(JR.cat("Test Error: ", JR.str(JR.toString(stringBuffer))), this, "test", e);
                }
            }
            this.logUtil.putF(JR.cat(JR.cat(JR.cat("Total Servers Failed: ", JR.str(list.size())), " Failed Servers: "), JR.str(JR.toString(list))), this, "test");
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(JR.cat("Test Error: ", JR.str(JR.toString(stringBuffer))), this, "test", e);
        }
        }
    

        public static void main(String[] args)
        {
        {
            LicenseClientAndServerTest licensingTest = new LicenseClientAndServerTest(args);
            licensingTest.test();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            LogUtil logUtil = LogUtil.getInstance();
            logUtil.put(CommonStrings.getInstance().EXCEPTION, "main()", "main()", e);
        }
        }
    }
}

