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

    public class DomDocumentHelper
    {
    

        public this()
        {
        }
    

        public static void init()
        {
        CommonPhoneStrings commonPhoneStrings = CommonPhoneStrings.getInstance();
        JSystem.setProperty("jdk.xml.maxElementDepth", commonPhoneStrings.ZERO);
        JSystem.setProperty("jdk.xml.xpathExprOpLimit", commonPhoneStrings.ZERO);
        JSystem.setProperty("jdk.xml.xpathTotalOpLimit", commonPhoneStrings.ZERO);
        String LIMIT = "500000";
        JSystem.setProperty("jdk.xml.maxGeneralEntitySizeLimit", LIMIT);
        JSystem.setProperty("jdk.xml.totalEntitySizeLimit", LIMIT);
        }
    

        public static Document create()
        {
        {
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document document = builder.newDocument();
            return document;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return null;
        }
        }
    

        public static Document create(InputStream inputStream)
        {
        {
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document document = builder.parse(inputStream);
            return document;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public static Document create(String xmlString)
        {
        {
            DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
            DocumentBuilder builder = factory.newDocumentBuilder();
            Document document = builder.parse(new StringBufferInputStream(xmlString));
            return document;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    }
}

