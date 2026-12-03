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

    public class LoggingInitInfo
    {
        public const String INITFILENAME = "logConfig.xml";
        public static String PACKAGE;
        public static BasicArrayList logConfigInfoList;
        public static bool hasRead;

        static this()
        {
            LoggingInitInfo.PACKAGE = PATH_GLOBALS.getInstance().INIT_PATH;
            LoggingInitInfo.logConfigInfoList = null;
            LoggingInitInfo.hasRead = false;
        }
    

        public this()
        {
        }
    

        public static Document getDoc()
        {
        String path = JR.cat(JR.str(URLGLOBALS.getWebappPath()), JR.str(LoggingInitInfo.PACKAGE));
        AbPath FILEABPATH = new AbPath(path, LoggingInitInfo.INITFILENAME);
        AbFile file = AbFile.createAbFileFromAbPath(FILEABPATH);
        Document document = DomDocumentHelper.create(new AbFileLocalInputStream(file));
        return document;
        }
    

        public static void write()
        {
        {
            LoggingInitInfo.hasRead = false;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    

        public static void read()
        {
        {
            Document document = LoggingInitInfo.getDoc();
            NodeList logConfigsNodeList = document.getElementsByTagName(LogConfigsData.getInstance().NAME);
            Node logConfigsNode = logConfigsNodeList.item(0);
            BasicArrayList logConfigNodeVector = DomSearchHelper.getAllNodes(LogConfigData.getInstance().NAME, logConfigsNode.getChildNodes());
            LoggingInitInfo.logConfigInfoList = new BasicArrayListD();
            int32 size = logConfigNodeVector.size();
            for (int32 i = 0; i < size; i++)
            {
                Node node = ((Node)(Object)(logConfigNodeVector.get(i)));
                LogConfig logConfigInfo = new LogConfig(node);
                LoggingInitInfo.logConfigInfoList.add(logConfigInfo);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    

        public static void setHasRead(bool value)
        {
        LoggingInitInfo.hasRead = value;
        }
    

        public static void updateIfNeeded()
        {
        if (!(LoggingInitInfo.hasRead))
        {
            LoggingInitInfo.read();
            LoggingInitInfo.hasRead = true;
            if (LoggingInitInfo.logConfigInfoList == null)
            {
                { JR.Throw(new JException("Read Failed")); return; }
            }
        }
        }
    

        public virtual bool isValid()
        {
        {
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return false;
        }
        }
    

        public static void set(BasicArrayList logConfigInfoVector)
        {
        LoggingInitInfo.logConfigInfoList = logConfigInfoVector;
        }
    

        public static BasicArrayList get()
        {
        LoggingInitInfo.updateIfNeeded();
        return LoggingInitInfo.logConfigInfoList;
        }
    

        public static BasicArrayList getTypeNameList()
        {
        LoggingInitInfo.updateIfNeeded();
        BasicArrayList allLogTypeVector = new BasicArrayListD();
        int32 size = LoggingInitInfo.logConfigInfoList.size();
        for (int32 index = 0; index < size; index++)
        {
            LogConfig logConfigInfo = ((LogConfig)(Object)(LoggingInitInfo.logConfigInfoList.objectArray[index]));
            BasicArrayList logTypeVector = logConfigInfo.getTypeVector();
            if (logConfigInfo.isEnabled())
            {
                allLogTypeVector.addAllList(logTypeVector);
            }
        }
        return allLogTypeVector;
        }
    

        public static BasicArrayList getTypeList()
        {
        LoggingInitInfo.updateIfNeeded();
        BasicArrayList allLogTypeVector = new BasicArrayListD();
        int32 size = LoggingInitInfo.logConfigInfoList.size();
        for (int32 index = 0; index < size; index++)
        {
            LogConfig logConfigInfo = ((LogConfig)(Object)(LoggingInitInfo.logConfigInfoList.objectArray[index]));
            BasicArrayList logTypeVector = logConfigInfo.getTypeVector();
            if (logConfigInfo.isEnabled())
            {
                allLogTypeVector.addAllList(logTypeVector);
            }
        }
        return allLogTypeVector;
        }
    

        public virtual int32 getNumberOfLogConfigs()
        {
        return LoggingInitInfo.logConfigInfoList.size();
        }
    

        public override String toString()
        {
        {
            Document document = LoggingInitInfo.getDoc();
            return XmlDocumentHelper.toString(document);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return "Error";
        }
        }
    }
}

