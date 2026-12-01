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

    public class NullInputRobot : AbstractInputRobot, InputRobotInterface
    {
        public LogUtil logUtil;
        public const String LIBRARY_NAME = "null";
        public const String NAME = "NULL";

        public void jfields_NullInputRobot()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this() : base(null)
        {
            this.jfields_NullInputRobot();
        
        }
    

        public virtual String getName()
        {
        return NullInputRobot.NAME;
        }
    

        public override HelpSet getHelpSet()
        {
        return null;
        }
    

        public virtual Point getMousePoint()
        {
        return PointFactory.getInstance(0, 0);
        }
    

        public virtual void keyPress(Object keycode)
        {
        this.logUtil.putF(JR.cat("KeyCode: ", JR.str(keycode)), this, "keyPress");
        }
    

        public virtual void keyRelease(Object keycode)
        {
        this.logUtil.putF(JR.cat("KeyCode: ", JR.str(keycode)), this, "keyRelease");
        }
    

        public override void mouseMove(Object x, Object y)
        {
        this.logUtil.putF(JR.cat(JR.cat(JR.cat("X: ", JR.str(x)), " Y: "), JR.str(y)), this, "mouseMove");
        }
    

        public virtual void mousePress(Object buttons)
        {
        this.logUtil.putF(JR.cat("Buttons: ", JR.str(buttons)), this, "mousePress");
        }
    

        public virtual void mouseRelease(Object buttons)
        {
        this.logUtil.putF(JR.cat("Buttons: ", JR.str(buttons)), this, "mouseRelease");
        }
    

        public virtual BufferedImage createScreenCapture(Rectangle screenRect)
        {
        return null;
        }
    

        public virtual void delay(Object ms)
        {
        }
    

        public virtual Object getAutoDelay()
        {
        return -1;
        }
    

        public virtual Color getPixelColor(Object x, Object y)
        {
        return null;
        }
    

        public virtual bool isAutoWaitForIdle()
        {
        return false;
        }
    

        public virtual void mouseWheel(Object wheelAmt)
        {
        }
    

        public virtual void setAutoDelay(Object ms)
        {
        }
    

        public virtual void setAutoWaitForIdle(bool isOn)
        {
        }
    

        public override String toString()
        {
        return "DirectXWindowsInputRobot";
        }
    

        public virtual void waitForIdle()
        {
        }
    

        public override void mouseMove(Point point)
        {
        base.mouseMove(point);
        }
    

        public override void mouseMoveToTarget(Rectangle rectangle)
        {
        base.mouseMoveToTarget(rectangle);
        }
    

        public override void mouseMoveToTarget(Rectangle rectangle, Object x, Object y)
        {
        base.mouseMoveToTarget(rectangle, x, y);
        }
    }
}

