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

    public class XslHelper
    {
        public static XslHelper instance;

        static this()
        {
            XslHelper.instance = new XslHelper();
        }
    

        public static XslHelper getInstance()
        {
        return XslHelper.instance;
        }
    

        public this()
        {
        }
    

        public virtual OutputStream translate(StreamSource xsltStreamSource, StreamSource xmlStreamSource, StreamResult streamResult)
        {
        {
            TransformerFactory transformerFactory = TransformerFactory.newInstance();
            Transformer transformer = transformerFactory.newTransformer(xsltStreamSource);
            transformer.transform(xmlStreamSource, streamResult);
            return streamResult.getOutputStream();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual OutputStream translate(URIResolver resolver, StreamSource xsltStreamSource, StreamSource xmlStreamSource, StreamResult streamResult)
        {
        {
            TransformerFactory tFactory = TransformerFactory.newInstance();
            tFactory.setURIResolver(resolver);
            Transformer transformer = tFactory.newTransformer(xsltStreamSource);
            transformer.transform(xmlStreamSource, streamResult);
            return streamResult.getOutputStream();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual String translateTemplate(Templates templates, StreamSource xmlStreamSource)
        {
        {
            ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
            StreamResult streamResult = new StreamResult(outputStream);
            templates.newTransformer().transform(xmlStreamSource, streamResult);
            return JR.toString(streamResult.getOutputStream());
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual String translate(StreamSource xsltStreamSource, Document xmlDocument)
        {
        {
            ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
            return JR.toString(this.translate(xsltStreamSource, new StreamSource(new StringBufferInputStream(XmlDocumentHelper.toString(xmlDocument))), new StreamResult(outputStream)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual String translate(StreamSource xsltStreamSource, StreamSource xmlStreamSource)
        {
        {
            ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
            return JR.toString(this.translate(xsltStreamSource, xmlStreamSource, new StreamResult(outputStream)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual String translate(URIResolver resolver, StreamSource xsltStreamSource, StreamSource xmlStreamSource)
        {
        {
            ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
            return JR.toString(this.translate(resolver, xsltStreamSource, xmlStreamSource, new StreamResult(outputStream)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual void export(File outputFile, String xsltFilePath, Document xmlDocument)
        {
        {
            outputFile.createNewFile();
            this.translate(new StreamSource(xsltFilePath), new StreamSource(new StringBufferInputStream(XmlDocumentHelper.toString(xmlDocument))), new StreamResult(outputFile));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    }
}

