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

    public class AbeHttpRequestInfo
    {
        public String NAME;
        public AbeHttpRequestInfoData abeHttpRequestInfoData;
        public CommonSeps commonSeps;
        public String httpUserAgent;
        public String remoteAddress;
        public String remoteHost;
        public String remoteHostByAddr;
        public String remotePort;
        public String requestedFilePath;

        public void jfields_AbeHttpRequestInfo()
        {
            this.NAME = "AbeHttpRequestInfo";
            this.abeHttpRequestInfoData = AbeHttpRequestInfoData.getInstance();
            this.commonSeps = CommonSeps.getInstance();
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_AbeHttpRequestInfo();
        StringUtil stringUtil = StringUtil.getInstance();
        this.httpUserAgent = stringUtil.getNonNull(((String)(Object)(hashMap.get(this.abeHttpRequestInfoData.HTTP_USER_AGENT))));
        this.remoteAddress = stringUtil.getNonNull(((String)(Object)(hashMap.get(this.abeHttpRequestInfoData.REMOTE_ADDRESS))));
        this.remoteHost = stringUtil.getNonNull(((String)(Object)(hashMap.get(this.abeHttpRequestInfoData.REMOTE_HOST))));
        this.remoteHostByAddr = stringUtil.getNonNull(((String)(Object)(hashMap.get(this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS))));
        this.remotePort = stringUtil.getNonNull(((String)(Object)(hashMap.get(this.abeHttpRequestInfoData.REMOTE_PORT))));
        this.requestedFilePath = stringUtil.getNonNull(((String)(Object)(hashMap.get(this.abeHttpRequestInfoData.REQUEST_FILE_PATH))));
        }
    

        public this(HttpServletRequest httpServletRequest)
        {
            this.jfields_AbeHttpRequestInfo();
        StringUtil stringUtil = StringUtil.getInstance();
        this.httpUserAgent = stringUtil.EMPTY_STRING;
        Enumeration enumuration = httpServletRequest.getHeaderNames();
        while (enumuration.hasMoreElements())
        {
            String key = ((String)(Object)(enumuration.nextElement()));
            String value = httpServletRequest.getHeader(key);
            if (JString.indexOf(key, "user") >= 0)
            {
                this.httpUserAgent = JR.cat(JR.cat(JR.cat("key: ", JR.str(key)), " value: "), JR.str(value));
            }
        }
        this.remoteHostByAddr = stringUtil.EMPTY_STRING;
        this.remoteAddress = httpServletRequest.getRemoteAddr();
        this.remoteHost = httpServletRequest.getRemoteHost();
        this.requestedFilePath = httpServletRequest.getServletPath();
        this.remotePort = JInteger.toString(httpServletRequest.getRemotePort());
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(this.abeHttpRequestInfoData.HTTP_USER_AGENT, this.httpUserAgent);
        hashMap.put(this.abeHttpRequestInfoData.REMOTE_ADDRESS, this.remoteAddress);
        hashMap.put(this.abeHttpRequestInfoData.REMOTE_HOST, this.remoteHost);
        hashMap.put(this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS, this.remoteHostByAddr);
        hashMap.put(this.abeHttpRequestInfoData.REMOTE_PORT, this.remotePort);
        hashMap.put(this.abeHttpRequestInfoData.REQUEST_FILE_PATH, this.requestedFilePath);
        return hashMap;
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList vector = new BasicArrayListD();
        vector.add(this.httpUserAgent);
        vector.add(this.remoteAddress);
        vector.add(this.remoteHost);
        vector.add(this.remoteHostByAddr);
        vector.add(this.remotePort);
        vector.add(this.requestedFilePath);
        return vector;
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_(this.NAME).append_(this.commonSeps.COLON_SEP).append_(this.abeHttpRequestInfoData.HTTP_USER_AGENT).append_(this.commonSeps.COLON_SEP).append_(this.httpUserAgent).append_(this.commonSeps.SPACE).append_(this.abeHttpRequestInfoData.REMOTE_ADDRESS).append_(this.commonSeps.COLON_SEP).append_(this.remoteAddress).append_(this.commonSeps.SPACE).append_(this.abeHttpRequestInfoData.REMOTE_HOST).append_(this.commonSeps.COLON_SEP).append_(this.remoteHost).append_(this.commonSeps.SPACE).append_(this.abeHttpRequestInfoData.REMOTE_HOST_BY_ADDRESS).append_(this.commonSeps.COLON_SEP).append_(this.remoteHostByAddr).append_(this.commonSeps.SPACE).append_(this.abeHttpRequestInfoData.REMOTE_PORT).append_(this.commonSeps.COLON_SEP).append_(this.remotePort).append_(this.commonSeps.SPACE).append_(this.abeHttpRequestInfoData.REQUEST_FILE_PATH).append_(this.commonSeps.COLON_SEP).append_(this.requestedFilePath));
        }
    }
}

