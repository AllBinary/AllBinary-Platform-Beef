// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class XmlDocumentHelper
    {
        public LogUtil logUtil;
        public String INDENT_NUMBER;
        public int32 indent;
        public bool ignoreDeclaration;
        public static XmlDocumentHelper instance;

        static this()
        {
            XmlDocumentHelper.instance = new XmlDocumentHelper();
        }

        public void jfields_XmlDocumentHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.INDENT_NUMBER = "indent-number";
        }
    

        public static XmlDocumentHelper getInstance()
        {
        return XmlDocumentHelper.instance;
        }
    

        public this()
        {
            this.jfields_XmlDocumentHelper();
        this.init(4, true);
        }
    

        public virtual void init(int32 indent, bool ignoreDeclaration)
        {
        this.indent = indent;
        this.ignoreDeclaration = ignoreDeclaration;
        }
    

        public Transformer createTransformer(int32 indent, bool ignoreDeclaration)
        {
        BooleanFactory booleanFactory = BooleanFactory.getInstance();
        TransformerFactory transformerFactory = TransformerFactory.newInstance();
        transformerFactory.setAttribute(this.INDENT_NUMBER, indent);
        Transformer transformer = transformerFactory.newTransformer();
        transformer.setOutputProperty(OutputKeys.ENCODING, CharacterSetData.getInstance().UTF_8);
        transformer.setOutputProperty(OutputKeys.OMIT_XML_DECLARATION, ((ignoreDeclaration) ? (booleanFactory.YES) : (booleanFactory.NO)));
        transformer.setOutputProperty(OutputKeys.INDENT, booleanFactory.YES);
        return transformer;
        }
    

        public virtual Transformer createTransformer()
        {
        int32 currentIndent = 0;
        bool currentIgnoreDeclaration = false;
        {
            currentIndent = this.indent;
            currentIgnoreDeclaration = this.ignoreDeclaration;
        }
        return this.createTransformer(currentIndent, currentIgnoreDeclaration);
        }
    

        public virtual String format(String xmlString)
        {
        return this.formatWithTransformer(xmlString, this.createTransformer());
        }
    

        public virtual String formatWithTransformer(String xmlString, Transformer transformer)
        {
        InputSource src = new InputSource(new StringReader(xmlString));
        Document document = DocumentBuilderFactory.newInstance().newDocumentBuilder().parse(src);
        Writer out_ = new StringWriter();
        transformer.transform(new DOMSource(document), new StreamResult(out_));
        return JR.toString(out_);
        }
    

        public static String toString(Document document)
        {
        {
            DOMSource domSource = new DOMSource(document);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            StreamResult streamResult = new StreamResult(byteArrayOutputStream);
            TransformerFactory copyTransformerFactory = TransformerFactory.newInstance();
            Transformer copyTransformer = copyTransformerFactory.newTransformer();
            copyTransformer.transform(domSource, streamResult);
            return JR.toString(byteArrayOutputStream);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    }
}

