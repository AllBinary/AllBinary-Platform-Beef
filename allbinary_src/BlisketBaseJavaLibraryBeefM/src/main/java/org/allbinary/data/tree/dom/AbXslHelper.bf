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

    public class AbXslHelper
    {
        public static AbXslHelper instance;

        static this()
        {
            AbXslHelper.instance = new AbXslHelper();
        }

        public this()
        {
        }
    

        public static AbXslHelper getInstance()
        {
        return AbXslHelper.instance;
        }
    

        public virtual String translate(AbFile xslFile, AbFile xmlFile)
        {
        return this.translate(xslFile.getAbsolutePath(), xmlFile.getAbsolutePath());
        }
    

        public virtual String translate(AbPath xslPath, AbPath xmlPath)
        {
        return this.translate(xslPath.getPath(), xmlPath.getPath());
        }
    

        public virtual String translate(String xsltFilePath, String xmlFilePath)
        {
        {
            ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
            return JR.toString(XslHelper.getInstance().translate(new StreamSource(xsltFilePath), new StreamSource(xmlFilePath), new StreamResult(outputStream)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    }
}

