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

    public class RequestWorkFlowFactory
    {
    

        public this()
        {
        }
    

        public static WorkFlowInterface getInstance(ServletRequest request, ServletResponse response, ServletConfig servletConfig, ServletContext servletContext)
        {
        HttpServletRequest httpRequest = ((HttpServletRequest)(Object)(request));
        String requestCommand = httpRequest.getPathInfo();
        int32 index = JString.indexOf(requestCommand, AbPathData.getInstance().SEPARATOR);
        String storeName = JString.substring(requestCommand, 0, index);
        String requestName = JString.substring(requestCommand, index, JString.length(requestCommand));
        return WorkFlowEntityFactory.getInstance().create2().get(requestName, storeName);
        }
    

        public static WorkFlowInterface getInstance(HashMap hashMap, PageContext pageContext)
        {
        String workFlowName = ((String)(Object)(pageContext.getRequest().getParameter(WorkFlowData.getInstance().NAME)));
        WeblisketSession weblisketSession = new WeblisketSession(hashMap, pageContext);
        String storeName = weblisketSession.getStoreName();
        return WorkFlowEntityFactory.getInstance().create2().get(workFlowName, storeName);
        }
    }
}

