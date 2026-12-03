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

    public class AbResponseHandler
    {
        public LogUtil logUtil;

        public void jfields_AbResponseHandler()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_AbResponseHandler();
        }
    

        public static void sendJspTagRedirect(PageContext pageContext, JException e)
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                logUtil.put("Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", e);
            }
            AbResponseHandler.sendRedirect(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance().ERRORPAGE);
        }
        if (JR.jcatching)
        {
            JException e2 = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR))
            {
                logUtil.put("Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", e);
            }
            { JR.Throw(new JspTagException()); return; }
        }
        }
    

        public static void sendServletRedirect(PageContext pageContext, JException e)
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                logUtil.put("Jsp Tag Exception", "AbResponseHandler", "sendJspRedirect()", e);
            }
            AbResponseHandler.sendRedirect(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance().ERRORPAGE);
        }
        if (JR.jcatching)
        {
            JException e2 = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR))
            {
                logUtil.put("Exception in Redirect Handling", "AbResponseHandler", "sendJspRedirect", e);
            }
            { JR.Throw(new ServletException()); return; }
        }
        }
    

        public static void sendJspTagLicensingRedirect(PageContext pageContext, JException e)
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                logUtil.put("Licensing Exception", "AbResponseHandler", "sendJspTagLicensingRedirect()", e);
            }
            AbResponseHandler.sendRedirect(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance().LICENSEERRORPAGE);
        }
        if (JR.jcatching)
        {
            JException e2 = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR))
            {
                logUtil.put("Exception in Redirect Handling", "AbResponseHandler", "sendJspTagLicensingRedirect", e);
            }
            { JR.Throw(new JspTagException()); return; }
        }
        }
    

        public static void sendServletLicensingRedirect(PageContext pageContext, JException e)
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAGERROR))
            {
                logUtil.put("Licensing Exception", "AbResponseHandler", "sendServletLicensingRedirect()", e);
            }
            AbResponseHandler.sendRedirect(pageContext, FREEBLISKET_PATH_GLOBALS.getInstance().LICENSEERRORPAGE);
        }
        if (JR.jcatching)
        {
            JException e2 = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().LICENSINGERROR))
            {
                logUtil.put("Exception in Redirect Handling", "AbResponseHandler", "sendServletLicensingRedirect", e);
            }
            { JR.Throw(new ServletException()); return; }
        }
        }
    

        public static void sendRedirect(PageContext pageContext, String page)
        {
        HttpServletRequest request = ((HttpServletRequest)(Object)(pageContext.getRequest()));
        HttpServletResponse response = ((HttpServletResponse)(Object)(pageContext.getResponse()));
        RequestDispatcher requestDispatcher = request.getRequestDispatcher(page);
        if (response.isCommitted())
        {
            response.sendRedirect(page);
        }
        else
        {
            {
                requestDispatcher.forward(request, response);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                pageContext.getOut().print(JR.cat("Error: ", JR.str(page)));
            }
        }
        }
    }
}

