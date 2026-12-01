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

    public class KeyboardInputAutomationProcessor
    {
    

        public this()
        {
        }
    

        public static void process(KeyboardActionScriptInputInterface keyActionScriptInputInterface)
        {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().START), JR.str(JR.toString(keyActionScriptInputInterface))), "KeyInputAutomationProcessor", commonStrings.PROCESS);
        InputRobotInterface inputRobotInterface = keyActionScriptInputInterface.getInputRobotInterface();
        Object[] integer = keyActionScriptInputInterface.getKeyArray();
        if (keyActionScriptInputInterface.getDelayBetweenKeys() == 0)
        {
            for (int32 index = 0; index < ((int32)keyActionScriptInputInterface.getKeyArray().Count); index++)
            {
                if (keyActionScriptInputInterface.isPress())
                {
                    inputRobotInterface.keyPress(integer[index]);
                }
            }
            Thread.sleep(keyActionScriptInputInterface.getTime());
            for (int32 index = ((int32)keyActionScriptInputInterface.getKeyArray().Count) - 1; index >= 0; index--)
            {
                if (keyActionScriptInputInterface.isRelease())
                {
                    inputRobotInterface.keyRelease(integer[index]);
                }
            }
        }
        else
        {
            for (int32 index = 0; index < ((int32)keyActionScriptInputInterface.getKeyArray().Count); index++)
            {
                if (keyActionScriptInputInterface.isPress())
                {
                    inputRobotInterface.keyPress(integer[index]);
                }
                Thread.sleep(keyActionScriptInputInterface.getTime());
                if (keyActionScriptInputInterface.isRelease())
                {
                    inputRobotInterface.keyRelease(integer[index]);
                }
                TimeDelayHelper timeHelper = new TimeDelayHelper(keyActionScriptInputInterface.getDelayBetweenKeys());
                int32 toLong = 0;
                while ((!(timeHelper.isTimeTNT())) || (toLong > 6000))
                {
                    toLong++;
                    Thread.sleep(50);
                }
            }
        }
        }
    }
}

