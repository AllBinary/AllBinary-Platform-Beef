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

    public class SetLicenseInitInfo
    {
        public BasicArrayList vector;
        public static BufferedReader stdinput;

        static this()
        {
            SetLicenseInitInfo.stdinput = new BufferedReader(new InputStreamReader(JSystem.in_));
        }

        public void jfields_SetLicenseInitInfo()
        {
            this.vector = new BasicArrayListD();
        }
    

        public this(String[] options)
        {
            this.jfields_SetLicenseInitInfo();
        LicenseInitInfoUtil.getInstance().setFilePath(JR.cat(JR.str(PrintLicenseInitInfo.PATH), JR.str(PATH_GLOBALS.getInstance().INIT_PATH)));
        for (int32 index = 1; index < ((int32)options.Count); index++)
        {
            this.vector.add(options[index]);
        }
        }
    

        public virtual LicenseInitInfo getLicenseInitInfo()
        {
        LicenseInitInfoUtil licenseInitInfoUtil = LicenseInitInfoUtil.getInstance();
        if (FileFactory.getInstance().isFile(licenseInitInfoUtil.INITFILENAME))
        {
            return licenseInitInfoUtil.read();
        }
        else
        {
            return new LicenseInitInfo();
        }
        }
    

        public virtual void createNewLicenseInitInfo(BasicArrayList licenceServerVector)
        {
        {
            if (licenceServerVector == null)
            {
                { JR.Throw(new JException("null BasicArrayList Passed - Just Make Empty if you want")); return; }
            }
            LicenseInitInfo licenseInitInfo = this.getLicenseInitInfo();
            JSystem.out_.println("License Serv Example: http://www.dartstatistics.com/LicServ/serverssl.php");
            licenseInitInfo.clearServers();
            File file = new File(JR.cat(JR.str(PrintLicenseInitInfo.PATH), "licenseservers.txt"));
            FileReader reader = new FileReader(file);
            LineNumberReader lineNumberReader = new LineNumberReader(reader);
            while (lineNumberReader.ready())
            {
                licenseInitInfo.addServer(lineNumberReader.readLine());
            }
            LicenseInitInfoUtil.getInstance().write(licenseInitInfo);
            LicenseInitInfoUtil.getInstance().read();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            JSystem.out_.print(JR.cat("Error: ", JR.str(e)));
            e.printStackTrace();
        }
        }
    

        public static void main(String[] args)
        {
        SetLicenseInitInfo initInfo = new SetLicenseInitInfo(args);
        initInfo.createNewLicenseInitInfo(new BasicArrayListD());
        }
    }
}

