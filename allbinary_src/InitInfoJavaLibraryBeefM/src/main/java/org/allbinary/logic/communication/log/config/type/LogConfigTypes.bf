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

    public class LogConfigTypes
    {
        public const String JSP_ERROR_NO_FUNCTION = "in JSP Not In Function";
        public static BasicArrayList LOGGING;

        static this()
        {
            LogConfigTypes.LOGGING = new BasicArrayListD();
            {
        LogConfigTypes.init();
            }
        }
    
    

        public this()
        {
        }
    

        public static void init()
        {
        {
            PreLogUtil.put("Initialize LogconfigTypes", "LogConfigTypes", "init()");
            LogConfigTypeFactory.getInstance();
            LoggingInitInfo loggingInitInfo = new LoggingInitInfo();
            BasicArrayList logConfigTypeVector = LoggingInitInfo.getTypeList();
            PreLogUtil.put(JR.cat("Number Of Log Configs: ", JR.str(loggingInitInfo.getNumberOfLogConfigs())), "LogConfigTypes", "init()");
            PreLogUtil.put(JR.cat("Number Of Log Config Type Names: ", JR.str(logConfigTypeVector.size())), "LogConfigTypes", "init()");
            LogConfigTypes.LOGGING.addAllList(logConfigTypeVector);
            LogConfigTypes.LOGGING.add(LogConfigTypeFactory.getInstance().NETBEANS_MODULE);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.putSE("Unable to initialize LogConfigTypes", "LogConfigTypes", "init()", e);
        }
        }
    

        public static LogConfigType getInstance(Node node)
        {
        Node nameValueNode = DomSearchHelper.getNode(LogConfigTypeData.getInstance().NAME, node.getChildNodes());
        String name = DomNodeHelper.getTextNodeValue(nameValueNode);
        Node descriptionValueNode = DomSearchHelper.getNodeNoThrow(LogConfigTypeData.getInstance().DESCRIPTION, node.getChildNodes());
        if (descriptionValueNode != null)
        {
            String description = DomNodeHelper.getTextNodeValue(descriptionValueNode);
        }
        BasicArrayList availableLogConfigTypes = LogConfigType.availableLogConfigTypes;
        int32 size = availableLogConfigTypes.size();
        LogConfigType logConfigType = null;
        for (int32 index = 0; index < size; index++)
        {
            logConfigType = ((LogConfigType)(Object)(availableLogConfigTypes.get(index)));
            if (JString.compareTo(logConfigType.getName(), name) == 0)
            {
                return logConfigType;
            }
        }
        { JR.Throw(new JException(JR.cat("No Such LogConfigType: ", JR.str(name)))); return default; }
        }
    }
}

