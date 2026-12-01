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

    public class WorkFlowRequestHelper : ModifyTable
    {
        public LogUtil logUtil;
        public AbeClientInformationInterface abeClientInformation;
        public WorkFlowInterface workFlowInterface;

        public void jfields_WorkFlowRequestHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_WorkFlowRequestHelper();
        this.workFlowInterface = NewWorkFlowFactory.getInstance().getInstance(this.abeClientInformation, hashMap, pageContext);
        }
    

        public override String delete_()
        {
        {
            StringUtil stringUtil = StringUtil.getInstance();
            WorkFlowEntityFactory.getInstance().create2().delete_(this.workFlowInterface.getName(), stringUtil.EMPTY_STRING);
            String success = JR.cat(JR.cat(JR.cat(JR.cat("Successfully Removed the workflow with ", JR.str(WorkFlowData.getInstance().NAME)), "= "), JR.str(this.workFlowInterface.getName())), " from ");
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "delete()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            {
                String error = JR.cat(JR.cat(JR.cat(JR.cat("Failed to remove workflow with ", JR.str(WorkFlowData.getInstance().NAME)), "= "), JR.str(this.workFlowInterface.getName())), " from ");
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
                {
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e);
                }
                { JR.Throw(new JException(e)); return default; }
            }
            if (JR.jcatching)
            {
                JException e2 = (JException)(JR.jcaught);
                String error = "Failed to get data from workflowinterface to set error string";
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
                {
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, "delete()", e2);
                }
                return error;
            }
        }
        }
    

        public override String insert()
        {
        {
            String success = "New User Successfully added to the Users Table";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "add()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to add User";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "add()", e);
            }
            return error;
        }
        }
    

        public override String update()
        {
        {
            String success = "Updated WorkFlow Successfully";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGS))
            {
                this.logUtil.putF(success, this, "update()");
            }
            return success;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String error = "Failed to update WorkFlow";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "update()", e);
            }
            return error;
        }
        }
    }
}

