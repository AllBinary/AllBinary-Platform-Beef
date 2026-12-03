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

    public class BasicTextEmailHelper : TagHelper
    {
        public AbeClientInformationInterface abeClientInformation;
        public HashMap hashMap;
        public PageContext pageContext;

        public void jfields_BasicTextEmailHelper()
        {
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_BasicTextEmailHelper();
        this.pageContext = pageContext;
        this.hashMap = hashMap;
        }
    

        public virtual void send()
        {
        String adminEmailSubject = ((String)(Object)(this.hashMap.get("Subject")));
        String adminEmailTextBody = ((String)(Object)(this.hashMap.get("Body")));
        BasicEmailInfo adminBasicEmailInfo = ((BasicEmailInfo)(Object)(new AdminEmailInfo(adminEmailSubject, adminEmailTextBody)));
        EmailInfo adminEmailInfo = new EmailInfo(adminBasicEmailInfo);
        UserEmailEventHandler adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.INSTALLER);
        adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.INSTALLER, adminEmailInfo);
        }
    }
}

