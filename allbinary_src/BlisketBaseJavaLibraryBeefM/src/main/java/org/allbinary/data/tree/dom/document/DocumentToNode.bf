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

    public class DocumentToNode
    {
        public const String XMLROOT = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>";
        public const String XMLROOTSTART = "<?xml";
        public const String XMLROOTEND = "?>";
        public const String XMLJSPROOTSTART = "<jsp:root";
        public const String XMLEND = ">";
        public const String XMLJSPROOTENDSTART = "</jsp:root";
    

        public this()
        {
        }
    

        public static String convertDocumentToNodeString(String documentString)
        {
            var documentString = documentString;
        documentString = DocumentToNode.remove(documentString, DocumentToNode.XMLJSPROOTSTART, DocumentToNode.XMLEND);
        documentString = DocumentToNode.remove(documentString, DocumentToNode.XMLJSPROOTENDSTART, DocumentToNode.XMLEND);
        Replace replaceXmlRoot = new Replace(DocumentToNode.XMLROOT, StringUtil.getInstance().EMPTY_STRING);
        return replaceXmlRoot.all(documentString);
        }
    

        public static String removeXmlDefinitionFromDocumentString(String documentString)
        {
        return DocumentToNode.remove(documentString, DocumentToNode.XMLROOTSTART, DocumentToNode.XMLROOTEND);
        }
    

        public static String remove(String documentString, String start, String end)
        {
        int32 startIndex = 0;
        while (((startIndex = JString.indexOf(documentString, start))) != (-1))
        {
            if (startIndex >= 0)
            {
                int32 endIndex = JString.indexOf(documentString, end, startIndex);
                if (endIndex >= 0)
                {
                    String startString = JString.substring(documentString, 0, startIndex);
                    String resultString = JString.substring(documentString, endIndex + 1);
                    return JR.cat(JR.str(startString), JR.str(resultString));
                }
            }
        }
        return documentString;
        }
    }
}

