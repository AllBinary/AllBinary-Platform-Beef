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

    public class MouseInputAutomationProcessor
    {
    

        public this()
        {
        }
    

        public static void process(MouseActionScriptInputInterface mouseActionScriptInputInterface)
        {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonStrings = CommonStrings.getInstance();
        logUtil.putF(JR.toString(new StringMaker().append_("Start - Processing Mouse Input at: ").append_(JR.toString(mouseActionScriptInputInterface.getPoint())).append_(" clicks: ").appendint(mouseActionScriptInputInterface.getButtonClicks())), "MouseInputAutomationProcessor", commonStrings.PROCESS);
        InputRobotInterface inputRobotInterface = mouseActionScriptInputInterface.getInputRobotInterface();
        if ((mouseActionScriptInputInterface.getPoint().x != (-1)) && (mouseActionScriptInputInterface.getPoint().y != (-1)))
        {
            inputRobotInterface.mouseMove(mouseActionScriptInputInterface.getPoint());
        }
        Thread.sleep(mouseActionScriptInputInterface.getTime());
        if (mouseActionScriptInputInterface.getButtonClicks() != 0)
        {
            inputRobotInterface.mousePress(mouseActionScriptInputInterface.getButtonClicks());
            Thread.sleep(mouseActionScriptInputInterface.getTime());
            inputRobotInterface.mouseRelease(mouseActionScriptInputInterface.getButtonClicks());
        }
        Thread.sleep(mouseActionScriptInputInterface.getTime());
        }
    }
}

