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

    public class UploadFileServlet : HttpServlet
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public HashMap requestHashMap;
        public String fileName;

        public this()
        {
            this.jfields_UploadFileServlet();
        }

        public void jfields_UploadFileServlet()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public virtual void processRequest(HttpServletRequest request, HttpServletResponse response)
        {
        bool isError = false;
        InputStream inputStream = null;
        {
            defer
            {
            if (!(isError))
            {
                StreamUtil.getInstance().close(response.getOutputStream());
            }
            if (!(StreamUtil.getInstance().close(inputStream)))
            {
            }
            }
            BlisketServletUtil.getInstance().init(request);
            this.requestHashMap = new MultipartRequestParams(request).toHashMap();
            String filePath = ((String)(Object)(this.requestHashMap.get(FileUploadData.getInstance().UPLOAD_TO_FILE_PATH)));
            if (filePath == null)
            {
                isError = true;
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            HashMap hashMap = StdUtil.getInstance().createHashMap();
            AuthenticationHelper authenticationHelper = ((AuthenticationHelper)(Object)(new AuthenticationHelperFactory().getInstance(hashMap, request)));
            if (authenticationHelper.isAuthenticated())
            {
                if (AuthenticationHelperUtil.getInstance().isAuthorized(authenticationHelper, filePath))
                {
                    this.saveFile(filePath);
                    response.setContentType("text/plain");
                    response.getOutputStream().write(JString.getBytes("OK!"));
                }
                else
                {
                    isError = true;
                    response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "You are not Authorized");
                }
            }
            else
            {
                isError = true;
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
            isError = true;
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
        }
    

        public void saveFile(String filePath)
        {
            var filePath = filePath;
        AbFileOutputStream fileOutputStream = null;
        {
            defer
            {
            if (fileOutputStream != null)
            {
                fileOutputStream.close();
            }
            }
            FileItem fileItem = ((FileItem)(Object)(this.requestHashMap.get(FileUploadData.getInstance().FILE_DATA)));
            if ((fileItem != null) && (fileItem.getSize() > 1))
            {
                this.fileName = HttpRequestUtil.getInstance().generateFileName(fileItem.getName());
                if (JString.endsWith(filePath, "/") || JString.endsWith(filePath, "\\"))
                {
                    filePath = JR.cat(JR.str(filePath), JR.str(this.fileName));
                }
                AbFile file = AbFile.createAbFile(JR.cat(JR.str(URLGLOBALS.getWebappPath()), JR.str(filePath)));
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_("Uploaded File: ");
                    stringBuffer.append_(this.fileName);
                    stringBuffer.append_(" New File: ");
                    stringBuffer.append_(file.getPath());
                    this.logUtil.putF(JR.toString(stringBuffer), this, "saveFile()");
                }
                HttpFileUploadUtil.log(fileItem);
                int8[] byteArray = fileItem.get();
                if (file.isFile())
                {
                    file.delete_();
                    file.createNewFile();
                }
                fileOutputStream = AbFileOutputStream.createFromAbFile(file);
                fileOutputStream.write(byteArray);
            }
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
        return "Upload Cloud Files";
        }
    }
}

