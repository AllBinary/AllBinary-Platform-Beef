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

    public class TransformInfoHttpSearch : TransformInfoHttp
    {
    

        public this(SearchRequest searchRequest) : base(searchRequest.getPropertiesHashMap(), searchRequest.getPageContext())
        {
        
        if (searchRequest.getStoreFront().getName() != null)
        {
            this.setStoreName(searchRequest.getStoreFront().getName());
        }
        else
        {
            this.setStoreName(StringUtil.getInstance().EMPTY_STRING);
        }
        String dataFileName = searchRequest.getXslFile();
        this.setTemplateFile(dataFileName);
        }
    

        public String getPath()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(URLGLOBALS.getMainPath());
        stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH);
        stringBuffer.append_(this.getStoreName());
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        return JR.toString(stringBuffer);
        }
    

        public override AbPath getTemplateFilePath()
        {
        return new AbPath(this.getPath(), this.getTemplateFile());
        }
    

        public override AbPath getObjectConfigFilePath()
        {
        return new AbPath(this.getPath(), this.getObjectConfigFile());
        }
    

        public override AbPath getDataFilePath()
        {
        return new AbPath(this.getPath(), this.getDataFile());
        }
    }
}

