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

    public class TableSearchRequest
    {
        public String xslFile;
        public String pageName;
        public String contentType;
        public String keywords;
        public SearchParams searchParams;
    

        public this(String keywords, SearchParams searchParams, String xslFile, String contentType)
        {
        this.keywords = keywords;
        this.searchParams = searchParams;
        this.xslFile = xslFile;
        this.pageName = this.pageName;
        this.contentType = contentType;
        }
    

        public virtual void setKeywords(String value)
        {
        this.keywords = value;
        }
    

        public virtual void setParams(SearchParams searchParams)
        {
        this.searchParams = searchParams;
        }
    

        public virtual void setXslFile(String value)
        {
        this.xslFile = value;
        }
    

        public virtual void setFileBaseName(String value)
        {
        this.pageName = value;
        }
    

        public virtual void setContentType(String value)
        {
        this.contentType = value;
        }
    

        public virtual String getKeywords()
        {
        return this.keywords;
        }
    

        public virtual SearchParams getParams()
        {
        return this.searchParams;
        }
    

        public virtual String getXslFile()
        {
        String path = JR.cat(JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)), JR.str(this.xslFile));
        return path;
        }
    

        public virtual String getFileBaseName()
        {
        return this.pageName;
        }
    

        public virtual String getContentType()
        {
        return this.contentType;
        }
    

        public virtual Node getFileBaseNameNode(Document document)
        {
        return ModDomHelper.createNameValueNodes(document, SearchData.FILENAME, this.getFileBaseName());
        }
    }
}

