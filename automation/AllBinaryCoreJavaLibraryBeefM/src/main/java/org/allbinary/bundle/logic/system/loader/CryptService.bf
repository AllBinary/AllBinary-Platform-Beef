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

    public class CryptService
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public AbCryptUtil abCryptUtil;

        public void jfields_CryptService()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.abCryptUtil = AbCryptUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_CryptService();
        Globals.getInstance().init(ClassLoader.getSystemClassLoader(), "./");
        this.logUtil.putF(JR.cat("Set Globals: ", JR.str(URLGLOBALS.getWebappPath())), this, this.commonStrings.CONSTRUCTOR);
        }
    

        public virtual InputStream getDecryptedInputStream(AbeClientInformationInterface abeClientInformation, String name, InputStream inputStream)
        {
        {
            String key = AbKeys.getInstance().getKey(abeClientInformation, name);
            int8[] decrypted = this.abCryptUtil.decrypt(inputStream, key);
            return new ByteArrayInputStream(decrypted);
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            this.showLicenseDialog(abeClientInformation, e);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.showLicenseDialog(abeClientInformation, e);
        }
        return null;
        }
    

        public void showLicenseDialog(AbeClientInformationInterface abeClientInformation, JException e)
        {
        {
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            BasicTextJDialog basicTextJDialog = new BasicTextJDialog(e.getMessage());
            {
                AbeLicenseInterface abeLicenseInterface = AbeLicenseInterfaceFactory.getInstance().getLicenseInstance(abeClientInformation);
                if (!JR.same(abeLicenseInterface, AbeNoLicense.getInstance()))
                {
                    if (abeLicenseInterface.isValid())
                    {
                        basicTextJDialog.setText("Subscription Invalid");
                    }
                }
            }
            if (JR.jcatching)
            {
                LicensingException e2 = (LicensingException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e2);
            }
            basicTextJDialog.addCloseListener(new ExitCloseListener());
            basicTextJDialog.setVisible(true);
        }
        if (JR.jcatching)
        {
            JException e3 = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e3);
        }
        }
    }
}

