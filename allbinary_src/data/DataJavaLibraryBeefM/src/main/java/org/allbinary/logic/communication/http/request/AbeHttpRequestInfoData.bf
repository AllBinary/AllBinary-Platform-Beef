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

    public class AbeHttpRequestInfoData
    {
        public String HTTP_USER_AGENT;
        public String REMOTE_ADDRESS;
        public String REMOTE_HOST;
        public String REMOTE_HOST_BY_ADDRESS;
        public String REMOTE_PORT;
        public String REQUEST_FILE_PATH;
        public static AbeHttpRequestInfoData instance;

        static this()
        {
            AbeHttpRequestInfoData.instance = new AbeHttpRequestInfoData();
        }

        public void jfields_AbeHttpRequestInfoData()
        {
            this.HTTP_USER_AGENT = "HTTP_USER_AGENT";
            this.REMOTE_ADDRESS = "REMOTE_ADDRESS";
            this.REMOTE_HOST = "REMOTE_HOST";
            this.REMOTE_HOST_BY_ADDRESS = "REMOTE_HOST_BY_ADDRESS";
            this.REMOTE_PORT = "REMOTE_PORT";
            this.REQUEST_FILE_PATH = "REQUEST_FILE_PATH";
        }
    

        public static AbeHttpRequestInfoData getInstance()
        {
        return AbeHttpRequestInfoData.instance;
        }
    

        public this()
        {
            this.jfields_AbeHttpRequestInfoData();
        }
    }
}

