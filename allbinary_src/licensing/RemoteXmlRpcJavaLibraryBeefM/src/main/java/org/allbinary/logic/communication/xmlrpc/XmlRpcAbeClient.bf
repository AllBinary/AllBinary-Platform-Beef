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

    public class XmlRpcAbeClient
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String remoteMethod;
        public AbeClientInformationInterface clientInfo;
        public XmlRpcHandler client;
        public int32 server;
        public int32 start;
        public int32 maxServers;
        public bool isDone;
        public String START_SERVER;
        public String TRYING;
        public String SEP;
        public String CLIENT_INFO;
        public String RESULT;
        public String INVALID;
        public String EXCEPTION_IN_CLIENT;
        public String SERVER_REPORTED_ERROR;
        public String UNKNOWN_ERROR;
        public String TRYING_OTHER_SERVERS;
        public String HOST_NOT_RESOLVED_MSG;
        public String HOST_NOT_RESOLVED;
        public MyRandomFactory myRandomFactory;
        public static bool isOnline;

        static this()
        {
            XmlRpcAbeClient.isOnline = true;
        }

        public void jfields_XmlRpcAbeClient()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.client = NullXmlRpcHandler.NULL_XML_RPC_HANDLER;
            this.START_SERVER = "Start With Server #";
            this.TRYING = "Trying Server #";
            this.SEP = CommonLabels.getInstance().COLON_SEP;
            this.CLIENT_INFO = "Client Info: \n";
            this.RESULT = JR.cat(JR.str(CommonLabels.getInstance().RESULT_), JR.str(CommonSeps.getInstance().NEW_LINE));
            this.INVALID = "License data is Invalid Trying Other Servers";
            this.EXCEPTION_IN_CLIENT = "Exception in client";
            this.SERVER_REPORTED_ERROR = "Server reported error";
            this.UNKNOWN_ERROR = "Unknown License Retrieval Failure";
            this.TRYING_OTHER_SERVERS = "IOException Trying Other Servers";
            this.HOST_NOT_RESOLVED_MSG = "Not Trying Again Since Host Unresolved";
            this.HOST_NOT_RESOLVED = "Host is unresolved";
            this.myRandomFactory = MyRandomFactory.getInstance();
        }
    

        public this(AbeClientInformationInterface clientInfo, String remoteMethod)
        {
            this.jfields_XmlRpcAbeClient();
        this.remoteMethod = remoteMethod;
        this.clientInfo = clientInfo;
        if (clientInfo.getNumberOfLicenseServers() > 1)
        {
            this.maxServers = clientInfo.getNumberOfLicenseServers() - 2;
            this.start = this.myRandomFactory.getAbsoluteNextInt(this.maxServers) + 1;
        }
        else if (clientInfo.getNumberOfLicenseServers() == 1)
        {
            this.maxServers = 0;
            this.start = 0;
        }
        this.isDone = false;
        this.server = this.start;
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.START_SERVER);
        stringBuffer.appendint(this.getServer());
        stringBuffer.append_(this.SEP);
        stringBuffer.append_(clientInfo.getLicenseServer(this.getServer()));
        this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.CONSTRUCTOR);
        }
    

        public virtual Object get(Object anyType)
        {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
        return NullUtil.getInstance().NULL_OBJECT;
        }
    

        public virtual Object tryAnother(Object anyType)
        {
        if (this.getServer() < this.getMaxServers())
        {
            this.setServer(this.getServer() + 1);
        }
        else
        {
            this.setServer(0);
        }
        if ((this.getServer() != this.getStart()) && (!(this.isIsDone())))
        {
            return this.get(anyType);
        }
        else
        {
            this.setIsDone(true);
        }
        { JR.Throw(new JException("Tried All Servers But Still Failed")); return default; }
        }
    

        public virtual AbeClientInformationInterface getClientInfo()
        {
        return this.clientInfo;
        }
    

        public virtual XmlRpcHandler getClient()
        {
        return this.client;
        }
    

        public virtual void setClient(XmlRpcClient client)
        {
        this.client = client;
        }
    

        public virtual int32 getServer()
        {
        return this.server;
        }
    

        public virtual void setServer(int32 server)
        {
        this.server = server;
        }
    

        public virtual int32 getStart()
        {
        return this.start;
        }
    

        public virtual void setStart(int32 start)
        {
        this.start = start;
        }
    

        public virtual int32 getMaxServers()
        {
        return this.maxServers;
        }
    

        public virtual void setMaxServers(int32 maxServers)
        {
        this.maxServers = maxServers;
        }
    

        public virtual bool isIsDone()
        {
        return this.isDone;
        }
    

        public virtual void setIsDone(bool isDone)
        {
        this.isDone = isDone;
        }
    

        public virtual String getRemoteMethod()
        {
        return this.remoteMethod;
        }
    }
}

