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

    public class AbstractInputRobot
    {
        public LogUtil logUtil;
        public HelpSet helpSet;

        public void jfields_AbstractInputRobot()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HelpSet helpSet)
        {
            this.jfields_AbstractInputRobot();
        this.setHelpSet(helpSet);
        }
    

        public virtual HelpSet getHelpSet()
        {
        return this.helpSet;
        }
    

        public virtual void mouseMove(Point point)
        {
        this.mouseMove(point.x, point.y);
        this.logUtil.putF(JR.cat(JR.cat(JR.cat("Moved Mouse To: x: ", JR.str(point.x)), " y: "), JR.str(point.y)), this, "moveMouse");
        }
    

        public virtual void mouseMoveToTarget(Rectangle rectangle, Object x, Object y)
        {
        Point point = PointHelper.getCenterPoint(rectangle);
        this.mouseMove(point.x + x, point.y + y);
        this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat("Moved Mouse To: x: ", JR.str(point.x)), " y: "), JR.str(point.y)), " in the middle of: "), JR.str(rectangle)), this, "moveMouseToTarget");
        }
    

        public virtual void mouseMoveToTarget(Rectangle rectangle)
        {
        this.mouseMoveToTarget(rectangle, 0, 0);
        }
    

        public virtual void mouseMove(Object x, Object y)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public void setHelpSet(HelpSet helpSet)
        {
        this.helpSet = helpSet;
        }
    }
}

