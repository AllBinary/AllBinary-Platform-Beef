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

    public class RequestHandler : HttpServlet
    {
        public LogUtil logUtil;

        public this()
        {
            this.jfields_RequestHandler();
        }

        public void jfields_RequestHandler()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public virtual void init(ServletConfig config)
        {
        base.init(config);
        }
    

        public virtual void destroy()
        {
        }
    

        public virtual void processRequest(HttpServletRequest request, HttpServletResponse response)
        {
        {
            response.setContentType("text/html");
            PrintWriter out_ = response.getWriter();
            WorkFlowInterface workflowInterface = RequestWorkFlowFactory.getInstance(((ServletRequest)(Object)(request)), ((ServletResponse)(Object)(response)), this.getServletConfig(), this.getServletContext());
            if (workflowInterface != null)
            {
                out_.print(workflowInterface.process());
            }
            out_.flush();
            out_.close();
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SERVLETERROR))
            {
                this.logUtil.put("Servlet LicensingException", this, "processRequest()", e);
            }
            response.sendRedirect(this.abcs.globals.URLGLOBALS.LICENSEERRORPAGE);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SERVLETERROR))
            {
                this.logUtil.put("Servlet Exception", this, "processRequest()", e);
            }
            response.sendRedirect(this.abcs.globals.URLGLOBALS.ERRORPAGE);
        }
        }
    

        public virtual void doGet(HttpServletRequest request, HttpServletResponse response)
        {
        this.processRequest(request, response);
        }
    

        public virtual void doPost(HttpServletRequest request, HttpServletResponse response)
        {
        this.processRequest(request, response);
        }
    

        public virtual String getServletInfo()
        {
        return "WorkFlow Request Handler";
        }
    }
}

