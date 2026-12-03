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

    public class TestInputAutomationActionWorker : AbstractInputAutomationWorker
    {
        public LogUtil logUtil;
        public int32 sleep;

        public void jfields_TestInputAutomationActionWorker()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(int32 sleep, InputAutomationActionInterface inputAutomationActionInterface, ImageComparatorConstraintsInterface imageComparatorConstraintsInterface, MotionRectangleConstraintsInterface motionRectangleConstraintsInterface) : base(inputAutomationActionInterface)
        {
            this.jfields_TestInputAutomationActionWorker();
        
        this.logUtil.putF("BasicTestAttackWorder", this, this.commonStrings.CONSTRUCTOR);
        this.sleep = sleep;
        }
    

        public virtual void processBetweenWorkers()
        {
        Thread.sleep(2000);
        }
    

        public override void process()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.PROCESS);
        ABHashtable hashtable = InputRobotFactory.getInstance().get();
        Set set = hashtable.keySet();
        Object[] inputTypeNameArray = set.toArray();
        int32 size = ((int32)inputTypeNameArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            String inputTypeNameString = ((String)(Object)(inputTypeNameArray[index]));
            InputRobotInterface robot = ((InputRobotInterface)(Object)(hashtable.get(inputTypeNameString)));
            if (this.sleep > 0)
            {
                Thread.sleep(this.sleep);
            }
        }
        }
    }
}

