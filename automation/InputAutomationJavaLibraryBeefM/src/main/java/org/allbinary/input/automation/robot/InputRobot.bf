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

    public class InputRobot : InputRobotInterface
    {
        public LogUtil logUtil;
        public Robot robot;
        public const String NAME = "Java Robot";

        public void jfields_InputRobot()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(GraphicsDevice graphicsDevice)
        {
            this.jfields_InputRobot();
        this.robot = new Robot(graphicsDevice);
        }
    

        public virtual String getName()
        {
        return InputRobot.NAME;
        }
    

        public virtual HelpSet getHelpSet()
        {
        return null;
        }
    

        public virtual Point getMousePoint()
        {
        Point point = MouseInfo.getPointerInfo().getLocation();
        return point;
        }
    

        public virtual void mouseMoveToTarget(Rectangle rectangle, Object x, Object y)
        {
        Point point = PointHelper.getCenterPoint(rectangle);
        this.robot.mouseMove(point.x + x, point.y + y);
        String message = JR.toString(new StringMaker().append_("Moved Mouse To: x: ").appendint(point.x).append_(" y: ").appendint(point.y).append_(" in the middle of: ").append_(StringUtil.getInstance().toString(rectangle)));
        this.logUtil.putF(message, this, "moveMouseToTarget");
        }
    

        public virtual void mouseMove(Point point)
        {
        this.mouseMove(point.x, point.y);
        }
    

        public virtual void mouseMove(int32 x, int32 y)
        {
        this.robot.mouseMove(x, y);
        String message = JR.toString(new StringMaker().append_("Moved Mouse To: x: ").appendint(x).append_(" y: ").appendint(y));
        this.logUtil.putF(message, this, "moveMouse");
        }
    

        public virtual void mouseMoveToTarget(Rectangle rectangle)
        {
        this.mouseMoveToTarget(rectangle, 0, 0);
        }
    

        public virtual BufferedImage createScreenCapture(Rectangle screenRect)
        {
        return this.robot.createScreenCapture(screenRect);
        }
    

        public virtual void delay(Object ms)
        {
        this.robot.delay(ms);
        }
    

        public virtual Object getAutoDelay()
        {
        return this.robot.getAutoDelay();
        }
    

        public virtual Color getPixelColor(Object x, Object y)
        {
        return this.robot.getPixelColor(x, y);
        }
    

        public virtual bool isAutoWaitForIdle()
        {
        return this.robot.isAutoWaitForIdle();
        }
    

        public virtual void keyPress(Object keycode)
        {
        this.robot.keyPress(keycode);
        }
    

        public virtual void keyRelease(Object keycode)
        {
        this.robot.keyRelease(keycode);
        }
    

        public virtual void mouseMove(Object x, Object y)
        {
        this.robot.mouseMove(x, y);
        }
    

        public virtual void mousePress(Object buttons)
        {
        this.robot.mousePress(buttons);
        }
    

        public virtual void mouseRelease(Object buttons)
        {
        this.robot.mouseRelease(buttons);
        }
    

        public virtual void mouseWheel(Object wheelAmt)
        {
        this.robot.mouseWheel(wheelAmt);
        }
    

        public virtual void setAutoDelay(Object ms)
        {
        this.robot.setAutoDelay(ms);
        }
    

        public virtual void setAutoWaitForIdle(bool isOn)
        {
        this.robot.setAutoWaitForIdle(isOn);
        }
    

        public override String toString()
        {
        return JR.toString(this.robot);
        }
    

        public virtual void waitForIdle()
        {
        this.robot.waitForIdle();
        }
    

        public virtual void on()
        {
        }
    

        public virtual void off()
        {
        }
    }
}

