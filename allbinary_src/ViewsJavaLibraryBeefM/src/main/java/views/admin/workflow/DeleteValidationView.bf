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

    public class DeleteValidationView : WorkFlowView, ValidationComponentInterface
    {
        public LogUtil logUtil;
        public String workFlowName;

        public void jfields_DeleteValidationView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_DeleteValidationView();
        
        this.workFlowName = this.getPageContext().getRequest().getParameter(WorkFlowData.getInstance().NAME);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Name: ", JR.str(this.workFlowName)), this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual Object isValid()
        {
        {
            if (this.workFlowName == null)
            {
                return false;
            }
            if (WorkFlowEntityFactory.getInstance().create2().get(this.workFlowName, this.getWeblisketSession().getStoreName()) == null)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("WorkFlow does not exist.", this, this.commonStrings.IS_VALID);
                }
                return false;
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            if (this.workFlowName == null)
            {
                stringBuffer.append_("WorkFlow name is invalid<br />");
            }
            if (WorkFlowEntityFactory.getInstance().create2().get(this.workFlowName, this.getWeblisketSession().getStoreName()) == null)
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("WorkFlow does not exist.", this, "validationInfo()");
                }
                stringBuffer.append_("WorkFlow does not exist<br />");
            }
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
        }
        }
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

