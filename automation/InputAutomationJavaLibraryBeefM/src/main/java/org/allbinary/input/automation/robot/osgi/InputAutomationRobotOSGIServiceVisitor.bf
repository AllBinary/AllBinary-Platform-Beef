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

    public class InputAutomationRobotOSGIServiceVisitor : OSGIServiceVisitorInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;

        public void jfields_InputAutomationRobotOSGIServiceVisitor()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_InputAutomationRobotOSGIServiceVisitor();
        }
    

        public virtual Object visit(Object anyType)
        {
        return this.visit(((OSGIServiceInterface)(Object)(anyType)));
        }
    

        public virtual Object visit(OSGIServiceInterface osgiServiceInterface)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "visit");
            InputAutomationRobotServiceInterface inputAutomationRobotServiceInterface = ((InputAutomationRobotServiceInterface)(Object)(osgiServiceInterface));
            InputRobotInterface[] inputRobotInterfaceArray = inputAutomationRobotServiceInterface.getInputRobotInterfaceArray();
            for (int32 index = 0; index < ((int32)inputRobotInterfaceArray.Count); index++)
            {
                this.logUtil.putF(JR.cat("Adding: ", JR.str(inputRobotInterfaceArray[index].getName())), this, "visit");
                InputRobotFactory.getInstance().add(inputRobotInterfaceArray[index]);
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "visit", e);
            return false;
        }
        }
    }
}

