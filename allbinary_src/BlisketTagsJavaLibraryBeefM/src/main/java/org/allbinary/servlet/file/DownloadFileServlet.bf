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

    public class DownloadFileServlet : HttpServlet
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String DOWNLOAD;
        public int32 DEFAULT_BUFFER_SIZE;

        public this()
        {
            this.jfields_DownloadFileServlet();
        }

        public void jfields_DownloadFileServlet()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.DOWNLOAD = "download";
            this.DEFAULT_BUFFER_SIZE = 16384;
        }
    

        public virtual void processRequest(HttpServletRequest request, HttpServletResponse response)
        {
        InputStream inputStream = null;
        {
            defer
            {
            StreamUtil.getInstance().close(response.getOutputStream());
            if (!(StreamUtil.getInstance().close(inputStream)))
            {
            }
            }
            BlisketServletUtil.getInstance().init(request);
            String requestPath = request.getRequestURI();
            if (requestPath == null)
            {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            int32 beginIndex = JString.indexOf(requestPath, this.DOWNLOAD);
            String filePath = StringUtil.getInstance().EMPTY_STRING;
            if (beginIndex >= 0)
            {
                filePath = JString.substring(requestPath, beginIndex + JString.length(this.DOWNLOAD));
            }
            else
            {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
            AbFile file = AbFile.createAbFile(JR.cat(JR.str(URLGLOBALS.getWebappPath()), JR.str(filePath)));
            if (!(file.exists()))
            {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            HashMap hashMap = StdUtil.getInstance().createHashMap();
            AuthenticationHelper authenticationHelper = ((AuthenticationHelper)(Object)(new AuthenticationHelperFactory().getInstance(hashMap, request)));
            if (authenticationHelper.isAuthenticated())
            {
                if (AuthenticationHelperUtil.getInstance().isAuthorized(authenticationHelper, filePath))
                {
                    inputStream = CloudStreamUtil.getInstance().getFile(file);
                    String contentType = this.getServletContext().getMimeType(file.getName());
                    if (contentType == null)
                    {
                        contentType = "application/octet-stream";
                    }
                    response.reset();
                    response.setBufferSize(this.DEFAULT_BUFFER_SIZE);
                    response.setContentType(contentType);
                    response.setHeader("Content-Length", JString.valueOf(file.length()));
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_("attachment; filename=\"");
                    stringBuffer.append_(file.getName());
                    stringBuffer.append_(CommonSeps.getInstance().QUOTE);
                    response.setHeader("Content-Disposition", JR.toString(stringBuffer));
                    StreamUtil.getInstance().get(inputStream, response.getOutputStream(), new int8[16348]);
                }
                else
                {
                    response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "You are not Authorized");
                }
            }
            else
            {
                response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Please Login");
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "processRequest()", e);
            }
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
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
        return "Serves Up Cloud Files";
        }
    }
}

