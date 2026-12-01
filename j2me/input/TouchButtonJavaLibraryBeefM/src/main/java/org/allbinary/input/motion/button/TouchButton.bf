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
        public Animation hintAnimationInterface;
        public Rectangle rawRectangle;
        public int32 xBorder;
        public int32 yBorder;
        public Rectangle rectangleP;
        public CellPosition cellPositionP;
        public int32 animationX;
        public int32 animationY;
        public int32 hintAnimationY;

        public void jfields_TouchButton()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.rectangleP = RectangleFactory.SINGLETON;
        }
    

        public static TouchButton createButton(TouchButtonInput touchButtonInput, TouchButtonResource touchButtonResource, Rectangle rawRectangle, CellPosition cellPosition, int32 xBorder, int32 yBorder)
        {
        return new TouchButton(touchButtonInput, FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(touchButtonResource.RESOURCE).getInstance(0), FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance().get(touchButtonResource.HINT).getInstance(0), rawRectangle, cellPosition, xBorder, yBorder);
        }
    

        public this(TouchButtonInput touchButtonInput, Animation animationInterface, Animation hintAnimationInterface, Rectangle rawRectangle, CellPosition cellPosition, int32 xBorder, int32 yBorder)
        {
            this.jfields_TouchButton();
        this.touchButtonInput = touchButtonInput;
        this.animationInterface = animationInterface;
        this.hintAnimationInterface = hintAnimationInterface;
        this.rawRectangle = rawRectangle;
        this.cellPositionP = cellPosition;
        this.xBorder = xBorder;
        this.yBorder = yBorder;
        this.updateRectangle();
        this.logUtil.putF(JR.toString(new StringMaker().append_("Created: ").append_(JR.toString(this))), this, this.commonStrings.CONSTRUCTOR);
        }
    

        public virtual void paintHint(Graphics graphics)
        {
        this.hintAnimationInterface.paintXY(graphics, this.animationX, this.hintAnimationY);
        }
    

        public override void paint(Graphics graphics)
        {
        this.animationInterface.paintXY(graphics, this.animationX, this.animationY);
        }
    

        public virtual void updateRectangle()
        {
        {
            PointFactory pointFactory = PointFactory.getInstance();
            int32 x = this.rawRectangle.getWidth() * this.cellPositionP.getColumn();
            int32 y = this.rawRectangle.getHeight() * this.cellPositionP.getRow();
            this.rectangleP = new Rectangle(pointFactory.createXY(x + this.xBorder, y + this.yBorder), this.rawRectangle.getWidth(), this.rawRectangle.getHeight());
            GPoint point = this.rectangleP.getPoint();
            this.animationX = point.getX();
            this.animationY = point.getY();
            this.hintAnimationY = this.animationY - 32;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "updateRectangle", e);
        }
        }
    

        public virtual CellPosition getCellPosition()
        {
        return this.cellPositionP;
        }
    

        public virtual Rectangle getRectangle()
        {
        return this.rectangleP;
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
        stringBuffer.append_(stringUtil.toString(this.getRectangle()));
        stringBuffer.append_(" CellPosition: ");
        stringBuffer.append_(stringUtil.toString(this.cellPositionP));
        stringBuffer.append_(" xBorder: ");
        stringBuffer.appendint(this.xBorder);
        stringBuffer.append_(" yBorder: ");
        stringBuffer.appendint(this.yBorder);
        return JR.toString(stringBuffer);
        }
    }
}

