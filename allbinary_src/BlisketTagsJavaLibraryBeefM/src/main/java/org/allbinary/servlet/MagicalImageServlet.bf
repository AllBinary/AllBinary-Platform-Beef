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

    public class MagicalImageServlet : HttpServlet
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;

        public this()
        {
            this.jfields_MagicalImageServlet();
        }

        public void jfields_MagicalImageServlet()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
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
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
            }
            BlisketServletUtil.getInstance().init(request);
            String requestURI = request.getRequestURI();
            AbFile file = AbFile.createAbFile(JR.cat(JR.str(URLGLOBALS.getWebappPath()), JR.str(requestURI)));
            inputStream = CloudStreamUtil.getInstance().getFileAnyWhere(file);
            ByteArrayOutputStream outputStream = new ByteArrayOutputStream(8000);
            int8[] byteArray = StreamUtil.getInstance().getByteArray(inputStream, outputStream, new int8[16384]);
            response.setContentType("image/jpeg;charset=utf-8");
            response.getOutputStream().write(byteArray);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "processRequest()", e);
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
        return "Serves Up Image From Local or Cloud";
        }
    }
}

