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

    public class HttpData
    {
        public String EQUALS;
        public String PARAM_SEP;
        public String URL_PARAM_SEP;
        public String URL_LABEL;
        public static HttpData instance;

        static this()
        {
            HttpData.instance = new HttpData();
        }

        public void jfields_HttpData()
        {
            this.URL_LABEL = "Url: ";
        }
    

        public static HttpData getInstance()
        {
        return HttpData.instance;
        }
    

        public this()
        {
            this.jfields_HttpData();
        CommonSeps commonSeps = CommonSeps.getInstance();
        this.EQUALS = commonSeps.EQUALS;
        this.PARAM_SEP = commonSeps.AMPERSAND;
        this.URL_PARAM_SEP = commonSeps.QUESTION;
        }
    }
}

