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

    public class XmlRpcRemoteHighScoresClient : XmlRpcAbeClient
    {
        public LogUtil logUtil;
        public String page;

        public void jfields_XmlRpcRemoteHighScoresClient()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(AbeClientInformationInterface clientInfo, String page, String remoteMethod) : base(clientInfo, remoteMethod)
        {
            this.jfields_XmlRpcRemoteHighScoresClient();
        
        this.page = page;
        this.setServer(0);
        }
    

        public virtual Object get(Object anyType, CryptInterface cryptInterface)
        {
        {
            BasicArrayList param = new BasicArrayListD();
            String serverUrl = this.getClientInfo().getLicenseServer(this.getServer());
            int32 index = JString.lastIndexOf(serverUrl, (int32)(((char16)'/')));
            serverUrl = JR.cat(JR.str(JString.substring(serverUrl, 0, index + 1)), JR.str(this.page));
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.TRYING);
            stringBuffer.appendint(this.getServer());
            stringBuffer.append_(this.SEP);
            stringBuffer.append_(serverUrl);
            this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.GET);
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
            this.logUtil.put(JR.cat(JR.str(this.TRYING_OTHER_SERVERS), JR.str(ExceptionUtil.getInstance().getStackTrace(e))), this, this.commonStrings.GET, e);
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

