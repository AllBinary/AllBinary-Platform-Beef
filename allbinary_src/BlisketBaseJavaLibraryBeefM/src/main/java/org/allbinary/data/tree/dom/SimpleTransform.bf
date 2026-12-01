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

    public class SimpleTransform
    {
        public AbPath xsltFilePath;
        public AbPath dataFilePath;
    

        public this(AbPath xsltFilePath, AbPath dataFilePath)
        {
        this.xsltFilePath = xsltFilePath;
        this.dataFilePath = dataFilePath;
        }
    

        public virtual String transform()
        {
        AbFileLocalInputStream inputStream = new AbFileLocalInputStream(AbFile.createAbFileFromAbPath(this.xsltFilePath));
        Document document = DomDocumentHelper.create(new AbFileLocalInputStream(AbFile.createAbFileFromAbPath(this.dataFilePath)));
        String result = XslHelper.getInstance().translate(new StreamSource(inputStream), new StreamSource(new StringBufferInputStream(XmlDocumentHelper.toString(document))));
        return result;
        }
    }
}

