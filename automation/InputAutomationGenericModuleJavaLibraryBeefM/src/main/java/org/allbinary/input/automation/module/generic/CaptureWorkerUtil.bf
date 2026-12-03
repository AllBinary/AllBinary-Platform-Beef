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

    public class CaptureWorkerUtil
    {
        public LogUtil logUtil;

        public void jfields_CaptureWorkerUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_CaptureWorkerUtil();
        }
    

        public static void processProfileActionConditions(BasicArrayList vector, Object frame)
        {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        logUtil.putF(commonStrings.START, "CaptureWorkerUtil", "processProfileActionConditions");
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            ProfileActionScriptConditionInterface profileActionConditionInterface = ((ProfileActionScriptConditionInterface)(Object)(vector.get(index)));
            if (profileActionConditionInterface.shouldProcess(frame))
            {
                profileActionConditionInterface.process(frame);
            }
            else
            {
            }
        }
        }
    }
}

