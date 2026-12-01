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

    public interface InputRobotInterface
    {
        String getName();
        HelpSet getHelpSet();
        BufferedImage createScreenCapture(Rectangle screenRect);
        void delay(Object ms);
        Object getAutoDelay();
        Color getPixelColor(Object x, Object y);
        bool isAutoWaitForIdle();
        void keyPress(Object keycode);
        void keyRelease(Object keycode);
        Point getMousePoint();
        void mouseMove(Object x, Object y);
        void mousePress(Object buttons);
        void mouseRelease(Object buttons);
        void mouseWheel(Object wheelAmt);
        void setAutoDelay(Object ms);
        void setAutoWaitForIdle(bool isOn);
        void waitForIdle();
        void mouseMove(Point point);
        void mouseMoveToTarget(Rectangle rectangle);
        void mouseMoveToTarget(Rectangle rectangle, Object x, Object y);
    }
}

