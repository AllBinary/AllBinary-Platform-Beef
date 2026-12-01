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

    public class PrintLicenseInitInfo
    {
        public const String PATH = "G:\\mnt\\bc\\mydev\\work\\allbinary_src\\licensing\\data\\";
    

        public this(String[] options)
        {
        LicenseInitInfoUtil.getInstance().setFilePath(JR.cat(JR.str(PrintLicenseInitInfo.PATH), JR.str(PATH_GLOBALS.getInstance().INIT_PATH)));
        }
    

        public virtual LicenseInitInfo getLicenseInitInfo()
        {
        LicenseInitInfoUtil licenseInitInfoUtil = LicenseInitInfoUtil.getInstance();
        if (FileFactory.getInstance().isFile(licenseInitInfoUtil.getFilePath()))
        {
            return licenseInitInfoUtil.read();
        }
        else
        {
            JSystem.out_.println(JR.cat("No Licence File at: ", JR.str(licenseInitInfoUtil.getFilePath())));
            return new LicenseInitInfo();
        }
        }
    

        public virtual void printInitInfo()
        {
        {
            LicenseInitInfo licenseInitInfo = this.getLicenseInitInfo();
            JSystem.out_.println(JR.cat("License ID: ", JR.str(licenseInitInfo.getLicenseId())));
            BasicArrayList list = licenseInitInfo.getServerList();
            int32 size = list.size();
            for (int32 index = 0; index < size; index++)
            {
                JSystem.out_.println(JR.cat("Lic Serv: ", JR.str(list.get(index))));
            }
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
        PrintLicenseInitInfo initInfo = new PrintLicenseInitInfo(args);
        initInfo.printInitInfo();
        }
    }
}

