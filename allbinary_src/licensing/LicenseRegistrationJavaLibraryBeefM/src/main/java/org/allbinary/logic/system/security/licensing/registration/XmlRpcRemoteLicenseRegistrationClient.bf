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

    public class XmlRpcRemoteLicenseRegistrationClient : XmlRpcAbeClient
    {
        public LogUtil logUtil;
        public String PAGE;

        public void jfields_XmlRpcRemoteLicenseRegistrationClient()
        {
            this.logUtil = LogUtil.getInstance();
            this.PAGE = "licenseregistrationserverssl.php";
        }
    

        public this(AbeClientInformationInterface clientInfo) : base(clientInfo, "LicenseRegistrationServer.process")
        {
            this.jfields_XmlRpcRemoteLicenseRegistrationClient();
        
        this.setServer(0);
        }
    

        public virtual Object get(Object anyType, CryptInterface cryptInterface)
        {
        {
            String server = this.getClientInfo().getLicenseServer(this.getServer());
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.TRYING);
            stringBuffer.appendint(this.getServer());
            stringBuffer.append_(this.SEP);
            stringBuffer.append_(server);
            this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().START_LABEL), JR.str(JR.toString(stringBuffer))), this, this.commonStrings.GET);
            BasicArrayList param = new BasicArrayListD();
            String serverUrl = this.getClientInfo().getLicenseServer(this.getServer());
            int32 index = JString.lastIndexOf(serverUrl, "/");
            serverUrl = JR.cat(JR.str(JString.substring(serverUrl, 0, index + 1)), JR.str(this.PAGE));
            XmlRpcClient xmlRpcClient = new XmlRpcClient(serverUrl);
            this.setClient(xmlRpcClient);
            xmlRpcClient.setBasicAuthentication(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
            ABHashtable hashtable = ((ABHashtable)(Object)(anyType));
            this.logUtil.putF(JR.cat(JR.str(this.CLIENT_INFO), JR.str(JR.toString(hashtable))), this, this.commonStrings.GET);
            param.add(hashtable);
            Object result = xmlRpcClient.executeWithCrypt(this.getRemoteMethod(), param, cryptInterface);
            this.logUtil.putF(JR.cat(JR.str(this.RESULT), JR.str(JR.toString(result))), this, this.commonStrings.GET);
            XmlRpcAbeClient.isOnline = true;
            return result;
        }
        if (JR.jcatching)
        {
            JIOException e = (JIOException)(JR.jcaught);
            this.logUtil.putF(JR.cat(JR.str(this.TRYING_OTHER_SERVERS), JR.str(ExceptionUtil.getInstance().getStackTrace(e))), this, this.commonStrings.GET);
            if (!(JString.startsWith(e.getMessage(), this.HOST_NOT_RESOLVED)))
            {
                return this.tryAnother(anyType);
            }
            else
            {
                { JR.Throw(new JException(this.HOST_NOT_RESOLVED_MSG)); return default; }
            }
        }
        if (JR.jcatching)
        {
            XmlRpcException e = (XmlRpcException)(JR.jcaught);
            this.logUtil.put(this.SERVER_REPORTED_ERROR, this, this.commonStrings.GET, e);
            return this.tryAnother(anyType);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.UNKNOWN_ERROR, this, this.commonStrings.GET, e);
            return this.tryAnother(anyType);
        }
        }
    }
}

