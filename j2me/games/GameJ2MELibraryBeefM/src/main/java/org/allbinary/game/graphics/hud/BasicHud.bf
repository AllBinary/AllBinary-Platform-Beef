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

    public class BasicHud : UpdateMyFontInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public CanvasStrings canvasStrings;
        public BasicColorSetUtil basicSetColorUtil;
        public DisplayInfoSingleton displayInfo;
        public MyFontProcessor updateMyFontProcessor;
        public MyFontProcessor myFontProcessor;
        public int32 location;
        public int32 direction;
        public int32 bufferZone;
        public int32 bufferZoneY;
        public HudGraphicsPosition hudGraphicsPosition;
        public int32 x;
        public int32 y;
        public BasicColor basicColor;
        public int32 color;
        public int32 updateMaxWidth;
        public int32 updateMaxHeight;
        public int32 offsetY;

        public void jfields_BasicHud()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.canvasStrings = CanvasStrings.getInstance();
            this.basicSetColorUtil = BasicColorSetUtil.getInstance();
            this.displayInfo = DisplayInfoSingleton.getInstance();
            this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.hudGraphicsPosition = HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION;
            this.basicColor = BasicColorFactory.getInstance().BLACK;
        }
    

        public this(int32 location, int32 direction, int32 bufferZone, BasicColor basicColor)
        {
            this.jfields_BasicHud();
        this.setLocation(location);
        this.setDirection(direction);
        this.setBufferZone(bufferZone);
        this.onDisplayChangeEvent(DisplayInfoSingleton.getInstance().displayChangeEvent);
        this.setBasicColorP(basicColor);
        this.color = basicColor.intValue();
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        {
            this.hudGraphicsPosition = this.getHudGraphicsPositionWH(this.displayInfo.getLastWidth(), this.displayInfo.getLastHeight(), this.updateMaxWidth, this.updateMaxHeight);
            this.x = this.hudGraphicsPosition.getPoint().getX();
            this.setY(this.hudGraphicsPosition.getPoint().getY());
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT, e);
        }
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual int32 getLocation()
        {
        return this.location;
        }
    

        public virtual int32 getDirection()
        {
        return this.direction;
        }
    

        public virtual HudGraphicsPosition getHudGraphicsPositionWH(int32 width, int32 height, int32 maxWidth, int32 maxHeight)
        {
        int32 x = 0;
        int32 y = 0;
        int32 anchor = 0;
        BasicHudFactory basicHudFactory = BasicHudFactory.getInstance();
        if (basicHudFactory.BOTTOMLEFT == this.getLocation())
        {
            x = this.bufferZone + 2;
            y = (height - maxHeight) - this.bufferZone;
            anchor = Graphics.BOTTOM & Graphics.LEFT;
        }
        else if (basicHudFactory.BOTTOMRIGHT == this.getLocation())
        {
            x = width - maxWidth;
            y = (height - maxHeight) - this.bufferZone;
            anchor = Graphics.BOTTOM & Graphics.RIGHT;
        }
        else if (basicHudFactory.TOPLEFT == this.getLocation())
        {
            x = this.bufferZone + 2;
            y = this.bufferZoneY;
            anchor = Anchor.TOP_LEFT;
        }
        else if (basicHudFactory.TOPRIGHT == this.getLocation())
        {
            x = width - maxWidth;
            y = this.bufferZoneY;
            anchor = Graphics.TOP & Graphics.RIGHT;
        }
        else if (basicHudFactory.TOPCENTER == this.getLocation())
        {
            x = ((width - maxWidth) / 2);
            y = this.bufferZoneY;
            anchor = Graphics.TOP & Graphics.HCENTER;
        }
        else if (basicHudFactory.BOTTOMCENTER == this.getLocation())
        {
            x = ((width - maxWidth) / 2);
            y = (height - maxHeight) - this.bufferZone;
            anchor = Graphics.BOTTOM & Graphics.HCENTER;
        }
        else if (basicHudFactory.ABSOLUTE == this.getLocation())
        {
            x = maxHeight;
            y = maxWidth;
            anchor = 0;
        }
        return new HudGraphicsPosition(this.getPoint(x, y), anchor);
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
        {
        this.myFontProcessor = this.updateMyFontProcessor;
        }
    

        public virtual GPoint getPoint(int32 x, int32 y)
        {
        return PointFactory.getInstance().createXY(x, y);
        }
    

        public virtual int32 getBufferZone()
        {
        return this.bufferZone;
        }
    

        public virtual void setBufferZone(int32 bufferZone)
        {
        this.bufferZone = bufferZone;
        if (J2MEUtil.isHTML())
        {
            this.bufferZoneY = this.bufferZone;
        }
        else
        {
            this.bufferZoneY = this.bufferZone + 5;
        }
        }
    

        public virtual void setLocation(int32 location)
        {
        this.location = location;
        }
    

        public virtual void setDirection(int32 direction)
        {
        this.direction = direction;
        }
    

        public virtual HudGraphicsPosition getHudGraphicsPosition()
        {
        return this.hudGraphicsPosition;
        }
    

        public virtual int32 getColor()
        {
        return this.color;
        }
    

        public virtual int32 getX()
        {
        return this.x;
        }
    

        public virtual void setX(int32 x)
        {
        this.x = x;
        }
    

        public virtual void setBasicColorP(BasicColor basicColor)
        {
        this.basicColor = basicColor;
        }
    

        public virtual BasicColor getBasicColorP()
        {
        return this.basicColor;
        }
    

        public virtual void setY(int32 y)
        {
        this.y = y;
        }
    

        public virtual int32 getY()
        {
        return this.y;
        }
    

        public virtual void paintSSO(Graphics graphics, String string_, String string2, int32 offset)
        {
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        graphics.drawString(string_, this.x, this.getY(), this.hudGraphicsPosition.getAnchor());
        graphics.drawString(string2, this.x + offset, this.getY(), this.hudGraphicsPosition.getAnchor());
        }
    

        public virtual void paintSSOO(Graphics graphics, String string_, String string2, int32 offset, int32 offset2)
        {
        this.myFontProcessor.process(graphics);
        graphics.setColor(this.getColor());
        graphics.drawString(string_, this.x + offset, this.getY(), this.hudGraphicsPosition.getAnchor());
        graphics.drawString(string2, this.x + offset2, this.getY(), this.hudGraphicsPosition.getAnchor());
        }
    

        public virtual void paintDXY(Graphics graphics, char16[] charArray, int32 offset, int32 len, char16[] charArray2, int32 offset2, int32 len2, int32 xOffset, int32 xOffset2)
        {
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        int32 y = this.getY();
        graphics.drawChars(charArray, offset, len, this.x + xOffset, y, this.hudGraphicsPosition.getAnchor());
        graphics.drawChars(charArray2, offset2, len2, this.x + xOffset2, y, this.hudGraphicsPosition.getAnchor());
        }
    

        public virtual void paintDX(Graphics graphics, char16[] charArray, int32 offset, int32 len, char16[] charArray2, int32 offset2, int32 len2, int32 xOffset)
        {
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        int32 y = this.getY();
        graphics.drawChars(charArray, offset, len, this.x, y, this.hudGraphicsPosition.getAnchor());
        graphics.drawChars(charArray2, offset2, len2, this.x + xOffset, y, this.hudGraphicsPosition.getAnchor());
        }
    

        public virtual void paintOffsetAndLength(Graphics graphics, char16[] charArray, int32 offset, int32 len)
        {
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        int32 y = this.getY();
        graphics.drawChars(charArray, offset, len, this.x, y, this.hudGraphicsPosition.getAnchor());
        }
    

        public virtual void paintString(Graphics graphics, String string_)
        {
        this.myFontProcessor.process(graphics);
        this.basicSetColorUtil.setBasicColorP(graphics, this.getBasicColorP());
        int32 y = this.getY() + this.offsetY;
        graphics.drawString(string_, this.x, y, this.hudGraphicsPosition.getAnchor());
        }
    }
}

