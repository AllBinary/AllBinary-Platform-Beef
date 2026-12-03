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

    public class TouchButton : Paintable
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public TouchButtonInput touchButtonInput;
        public Animation animationInterface;
        public Rectangle rawRectangle;
        public int32 xBorder;
        public int32 yBorder;
        public Rectangle rectangle;
        public CellPosition cellPosition;
        public int32 animationX;
        public int32 animationY;

        public void jfields_TouchButton()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.rectangle = RectangleFactory.SINGLETON;
        }
    

        public this(TouchButtonInput touchButtonInput, AnimationInterface animationInterface, Rectangle rawRectangle, CellPosition cellPosition, int32 xBorder, int32 yBorder)
        {
            this.jfields_TouchButton();
        this.touchButtonInput = touchButtonInput;
        this.animationInterface = ((Animation)(Object)(animationInterface));
        this.rawRectangle = rawRectangle;
        this.cellPosition = cellPosition;
        this.xBorder = xBorder;
        this.yBorder = yBorder;
        this.updateRectangle();
        this.logUtil.putF(JR.toString(new StringMaker().append_("Created: ").append_(JR.toString(this))), this, this.commonStrings.CONSTRUCTOR);
        }
    

        public override void paint(Graphics graphics)
        {
        this.animationInterface.paintXY(graphics, this.animationX, this.animationY);
        }
    

        public virtual void updateRectangle()
        {
        {
            int32 x = this.rawRectangle.getWidth() * this.cellPosition.getColumn();
            int32 y = this.rawRectangle.getHeight() * this.cellPosition.getRow();
            PointFactory pointFactory = PointFactory.getInstance();
            this.rectangle = new Rectangle(pointFactory.createXY(x + this.xBorder, y + this.yBorder), this.rawRectangle.getWidth(), this.rawRectangle.getHeight());
            GPoint point = this.rectangle.getPoint();
            this.animationX = point.getX();
            this.animationY = point.getY();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updateRectangle", e);
        }
        }
    

        public virtual CellPosition getCellPositionP()
        {
        return this.cellPosition;
        }
    

        public virtual Rectangle getRectangleP()
        {
        return this.rectangle;
        }
    

        public virtual TouchButtonInput getTouchButtonInput()
        {
        return this.touchButtonInput;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        StringUtil stringUtil = StringUtil.getInstance();
        stringBuffer.append_("TouchButton: ");
        stringBuffer.append_(stringUtil.toString(this.rectangle));
        stringBuffer.append_(" CellPosition: ");
        stringBuffer.append_(stringUtil.toString(this.cellPosition));
        stringBuffer.append_(" xBorder: ");
        stringBuffer.appendint(this.xBorder);
        stringBuffer.append_(" yBorder: ");
        stringBuffer.appendint(this.yBorder);
        return JR.toString(stringBuffer);
        }
    }
}

