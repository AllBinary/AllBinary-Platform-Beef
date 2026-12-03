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

    public class XmlRpcRemoteLogClient : XmlRpcAbeClient
    {
        public NoCrypt noCrypt;

        public void jfields_XmlRpcRemoteLogClient()
        {
            this.noCrypt = new NoCrypt();
        }
    

        public this(AbeClientInformationInterface clientInfo) : base(clientInfo, "SSLLogServ.logUtil")
        {
            this.jfields_XmlRpcRemoteLogClient();
        
        }
    

        public override Object get(Object anyType)
        {
        {
            BasicArrayList param = new BasicArrayListD();
            String serverUrl = this.getClientInfo().getLicenseServer(this.getServer());
            int32 index = JString.lastIndexOf(serverUrl, "/");
            serverUrl = JR.cat(JR.str(JString.substring(serverUrl, 0, index + 1)), "logservssl.php");
            XmlRpcClient xmlRpcClient = new XmlRpcClient(serverUrl);
            this.setClient(xmlRpcClient);
            xmlRpcClient.setBasicAuthentication(StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING);
            ABHashtable hashtable = ((ABHashtable)(Object)(anyType));
            param.add(hashtable);
            Object result = xmlRpcClient.executeWithCrypt(this.getRemoteMethod(), param, this.noCrypt);
            JSystem.out_.println(JR.cat(JR.cat(JR.str(CommonLabels.getInstance().RESULT_), JR.str(CommonSeps.getInstance().NEW_LINE)), JR.str(JR.toString(result))));
            return result;
        }
        if (JR.jcatching)
        {
            JIOException e = (JIOException)(JR.jcaught);
            JSystem.out_.println("IOException Trying Other Servers");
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
            return this.tryAnother(anyType);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return this.tryAnother(anyType);
        }
        }
    }
}

