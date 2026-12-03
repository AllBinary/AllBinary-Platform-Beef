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

    public class StaticPagesRequestHelper : AbContext, TagHelperInterface
    {
        public LogUtil logUtil;
        public AbeClientInformationInterface abeClientInformation;
        public HttpServletRequest request;
        public String storeName;
        public SearchParams searchParams;
        public String xslFile;

        public void jfields_StaticPagesRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        }
    

        public this(HashMap propertiesHashMap, PageContext pageContext) : base(propertiesHashMap, pageContext)
        {
            this.jfields_StaticPagesRequestHelper();
        
        this.request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        this.xslFile = ((String)(Object)(propertiesHashMap.get(TransformInfoData.getInstance().TEMPLATEFILENAME)));
        this.getFormData();
        }
    

        public void getFormData()
        {
        this.storeName = this.request.getParameter(StoreFrontData.getInstance().NAME);
        this.searchParams = new SearchParams(this.request);
        }
    

        public void email()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
            {
                this.logUtil.putF("Generated Static Pages Notification Email", this, "email");
            }
            StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.storeName);
            String adminEmailSubject = "Generated Static Pages Email Notification";
            String adminEmailTextBody = JR.cat("Generated static pages for store: ", JR.str(this.storeName));
            BasicEmailInfo adminBasicEmailInfo = ((BasicEmailInfo)(Object)(new AdminEmailInfo(adminEmailSubject, adminEmailTextBody)));
            BasicEmailInfo storeAdminBasicEmailInfo = ((BasicEmailInfo)(Object)(new StoreEmailInfo(storeFrontInterface, adminEmailSubject, adminEmailTextBody)));
            EmailInfo storeAdminEmailInfo = new EmailInfo(storeAdminBasicEmailInfo);
            EmailInfo adminEmailInfo = new EmailInfo(adminBasicEmailInfo);
            UserEmailEventHandler adminUserEmailEventHandler = AdminUserEmailEventHandlerSingletons.getInstance().getInstance(this.abeClientInformation, UserEmailEventNameData.STOREGENERATINGSTATICPAGES);
            UserEmailEventHandler storeAdminUserEmailEventHandler = StoreAdminUserEmailEventHandlerSingletons.getInstance().getInstance(UserEmailEventNameData.STOREGENERATINGSTATICPAGES, this.abeClientInformation, storeFrontInterface);
            storeAdminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.STOREGENERATINGSTATICPAGES, storeAdminEmailInfo);
            adminUserEmailEventHandler.receiveEmailInfo(UserEmailEventNameData.STOREGENERATINGSTATICPAGES, adminEmailInfo);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "email", e);
            }
        }
        }
    

        public virtual String generateStaticPages()
        {
        {
            String contentType = AcceptableResponseGenerator.getInstance().get(this.request);
            SearchRequest searchRequest = new SearchRequest(null, this.searchParams, this.xslFile, contentType, this.getPropertiesHashMap(), this.getPageContext());
            String success = ProductListingFactory.getInstance(searchRequest).generateAll(this.storeName);
            this.email();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "generateStaticPages()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to generate staticpages table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "generateStaticPages()", e);
            }
            return error;
        }
        }
    

        public virtual String makePublic()
        {
        {
            StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.storeName);
            AbPath fromAbPath = new AbPath(JR.cat(JR.str(storeFrontInterface.getTestHtmlPath()), JR.str(storeFrontInterface.getStaticPath())), StringUtil.getInstance().EMPTY_STRING);
            AbPath toAbPath = new AbPath(JR.cat(JR.cat(JR.cat(JR.str(URLGLOBALS.getWebappPath()), JR.str(storeFrontInterface.getName())), JR.str(AbPathData.getInstance().SEPARATOR)), JR.str(storeFrontInterface.getStaticPath())), StringUtil.getInstance().EMPTY_STRING);
            FileUtil.getInstance().copy(fromAbPath, toAbPath);
            String success = "Made Public";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "makePublic()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to makePublic";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "makePublic()", e);
            }
            return error;
        }
        }
    }
}

