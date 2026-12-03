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

    public class XmlRpcAbeLicenseRetrievalClient : XmlRpcAbeClient
    {
        public LogUtil logUtil;

        public void jfields_XmlRpcAbeLicenseRetrievalClient()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(AbeClientInformationInterface clientInfo) : base(clientInfo, "LicServ.getLicense")
        {
            this.jfields_XmlRpcAbeLicenseRetrievalClient();
        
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
            XmlRpcClient xmlRpcClient = new XmlRpcClient(server);
            this.setClient(xmlRpcClient);
            xmlRpcClient.setBasicAuthentication(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
            ABHashtable hashtable = this.getClientInfo().toHashtable();
            this.logUtil.putF(JR.cat(JR.str(this.CLIENT_INFO), JR.str(JR.toString(hashtable))), this, this.commonStrings.GET);
            param.add(hashtable);
            Object result = xmlRpcClient.executeWithCrypt(this.getRemoteMethod(), param, cryptInterface);
            this.logUtil.putF(JR.cat(JR.str(this.RESULT), JR.str(JR.toString(result))), this, this.commonStrings.GET);
            ABHashtable resultHashtable = ((ABHashtable)(Object)(result));
            if (!(AbeClientLicense.hasRequiredKeys(resultHashtable)))
            {
                this.logUtil.putF(this.INVALID, this, this.commonStrings.GET);
                return this.tryAnother(anyType);
            }
            AbeLicenseInterface abeLicenseInterface = new AbeClientLicense(resultHashtable);
            this.logUtil.putF(JR.cat(JR.str(this.commonStrings.END), JR.str(JR.toString(stringBuffer))), this, this.commonStrings.GET);
            XmlRpcAbeClient.isOnline = true;
            return abeLicenseInterface;
        }
        if (JR.jcatching)
        {
            JIOException e = (JIOException)(JR.jcaught);
            this.logUtil.put(this.EXCEPTION_IN_CLIENT, this, this.commonStrings.GET, e);
            this.logUtil.putF(JR.cat(JR.str(this.TRYING_OTHER_SERVERS), JR.str(ExceptionUtil.getInstance().getStackTrace(e))), this, this.commonStrings.GET);
            if (!(JString.startsWith(e.getMessage(), this.HOST_NOT_RESOLVED)))
            {
                return this.tryAnother(anyType);
            }
            else
            {
                XmlRpcAbeClient.isOnline = false;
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

