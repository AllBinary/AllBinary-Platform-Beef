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

    public class DomDocumentFileHelper
    {
    

        public this()
        {
        }
    

        public static Document createDocument(AbFile xmlFile)
        {
        {
            return DomDocumentHelper.create(AbFileInputStream.createFromAbFile(xmlFile));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public static void save(AbFile file, Document document)
        {
        AbDataOutputStream dataOutputStream = null;
        {
            defer
            {
            StreamUtil.getInstance().close(dataOutputStream);
            }
            TransformerFactory copyTransformerFactory = TransformerFactory.newInstance();
            Transformer copyTransformer = copyTransformerFactory.newTransformer();
            DOMSource domSource = new DOMSource(document);
            if (file.isFile())
            {
                file.delete_();
            }
            file.createNewFile();
            dataOutputStream = DataOutputStreamFactory.getInstance().getInstanceForAbFile(file);
            StreamResult streamResult = new StreamResult(dataOutputStream);
            copyTransformer.transform(domSource, streamResult);
            dataOutputStream.flush();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    }
}

