// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class SelectionHudPaintable : InitUpdatePaintable, UpdateMyFontInterface
    {
        public int32 y;
        public PrimitiveLongUtil primitiveLongUtil;
        public MyFontProcessor updateMyFontProcessor;
        public MyFontProcessor myFontProcessor;
        public int32 x;
        public int32 textX;
        public int32 imageX;
        public BasicColor basicColor;
        public int32 color;
        public int32 width;
        public int32 height;
        public String name;
        public Animation animationInterface;
        public int32 backgroundColor;

        public void jfields_SelectionHudPaintable()
        {
            this.y = CommonButtons.getInstance().STANDARD_BUTTON_SIZE + 17;
            this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.basicColor = BasicColorFactory.getInstance().BLACK;
            this.name = StringUtil.getInstance().EMPTY_STRING;
            this.animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0);
            this.backgroundColor = BasicColorFactory.getInstance().GREY.intValue();
        }
    

        public this()
        {
            this.jfields_SelectionHudPaintable();
        this.update();
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000);
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        CommonButtons commonButtons = CommonButtons.getInstance();
        Font font = graphics.getFont();
        this.setHeight(commonButtons.STANDARD_BUTTON_SIZE + font.getHeight());
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public override void update()
        {
        CommonButtons commonButtons = CommonButtons.getInstance();
        TouchButtonLocationHelper touchButtonLocationHelper = new TouchButtonLocationHelper();
        DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
        this.x = commonButtons.STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf();
        this.textX = this.getX() + 4;
        this.width = displayInfoSingleton.getLastWidth() - (this.getX() * 2);
        this.imageX = (this.getWidth() + touchButtonLocationHelper.getColumnsRemainderHalf()) - 10;
        this.myFontProcessor = this.updateMyFontProcessor;
        }
    

        public virtual void updateSelectionInfo()
        {
        }
    

        public virtual void updateInfo()
        {
        }
    

        public virtual PrimitiveLongUtil getPrimitiveLongUtil()
        {
        return this.primitiveLongUtil;
        }
    

        public virtual void setAnimationInterface(Animation animationInterface)
        {
        this.animationInterface = animationInterface;
        }
    

        public virtual Animation getAnimationInterface()
        {
        return this.animationInterface;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public override void setBasicColorP(BasicColor basicColor)
        {
        this.basicColor = basicColor;
        this.setColor(basicColor.intValue());
        }
    

        public virtual BasicColor getBasicColorP()
        {
        return this.basicColor;
        }
    

        public virtual void setColor(int32 color)
        {
        this.color = color;
        }
    

        public virtual int32 getColor()
        {
        return this.color;
        }
    

        public virtual int32 getWidth()
        {
        return this.width;
        }
    

        public virtual void setHeight(int32 height)
        {
        this.height = height;
        }
    

        public virtual int32 getHeight()
        {
        return this.height;
        }
    

        public virtual int32 getX()
        {
        return this.x;
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        graphics.setColor(this.backgroundColor);
        graphics.drawRect(this.getX(), this.y, this.getWidth(), this.getHeight());
        graphics.setColor(this.getColor());
        graphics.drawString(this.getName(), this.textX, this.y, 0);
        }
    }
}

