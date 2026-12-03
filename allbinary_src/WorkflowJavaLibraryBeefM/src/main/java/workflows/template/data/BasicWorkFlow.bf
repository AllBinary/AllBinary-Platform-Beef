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

    public class BasicWorkFlow : WorkFlowInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public AbeClientInformationInterface abeClientInformation;
        public ValidationComponentInterface validationDomNodeInterface;
        public HashMap propertiesHashMap;
        public PageContext pageContext;

        public void jfields_BasicWorkFlow()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance();
        }
    

        public this(HashMap propertiesHashMap, PageContext pageContext)
        {
            this.jfields_BasicWorkFlow();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().WORKFLOW))
        {
            this.logUtil.putF(JR.cat("Properties: ", JR.str(JR.toString(propertiesHashMap))), this, "BasicWorkFlow()");
        }
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        this.validationDomNodeInterface = ((ValidationComponentInterface)(Object)(TransformFactory.getInstance().getInstance(this.abeClientInformation, propertiesHashMap, pageContext)));
        }
    

        public virtual String getName()
        {
        return ((String)(Object)(this.getPropertiesHashMap().get(WorkFlowData.getInstance().NAME)));
        }
    

        public virtual HashMap getPropertiesHashMap()
        {
        return this.propertiesHashMap;
        }
    

        public virtual PageContext getPageContext()
        {
        return this.pageContext;
        }
    

        public virtual Object process()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().WORKFLOW))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
        }
        if (this.validationDomNodeInterface.isValid().booleanValue())
        {
            this.pageContext.getOut().print(this.validationDomNodeInterface.view());
            return JInteger.valueOf(TagSupport.EVAL_BODY_INCLUDE);
        }
        else
        {
            this.pageContext.getOut().print(this.validationDomNodeInterface.validationInfo());
            return JInteger.valueOf(TagSupport.SKIP_BODY);
        }
        }
    }
}

