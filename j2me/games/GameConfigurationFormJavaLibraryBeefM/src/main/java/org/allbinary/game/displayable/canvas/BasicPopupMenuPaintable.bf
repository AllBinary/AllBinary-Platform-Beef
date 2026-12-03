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

    public class BasicPopupMenuPaintable : Paintable, UpdateMyFontInterface
    {
        public BasicColorSetUtil basicSetColorUtil;
        public DrawVerticalStringUtil drawStringUtil;
        public String label;
        public BasicColor foregroundBasicColor;
        public MyFontProcessor myFontProcessor;
        public Rectangle rectangle;
        public int32 BORDER;
        public int32 heightOffset;
        public int32 offset;
        public Animation animationInterface;
        public const String NAME = "MENU";

        public void jfields_BasicPopupMenuPaintable()
        {
            this.basicSetColorUtil = BasicColorSetUtil.getInstance();
            this.drawStringUtil = DrawVerticalStringUtil.getInstance();
            this.myFontProcessor = new UpdateMyFontProcessor(this);
        }
    

        public this(Rectangle rectangle, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
        {
            this.jfields_BasicPopupMenuPaintable();
        this.foregroundBasicColor = foregroundBasicColor;
        this.label = BasicPopupMenuPaintable.NAME;
        this.rectangle = rectangle;
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML())
        {
            this.animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0);
        }
        else
        {
            this.animationInterface = new RectangleFilledAnimation(this.rectangle.getWidth(), this.rectangle.getHeight(), BasicColorFactory.getInstance().TRANSPARENT_GREY);
        }
        this.init(rectangle);
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        Features features = Features.getInstance();
        bool isOpenGL = features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL);
        this.drawStringUtil.updateMeasurement(graphics, this.label);
        int32 BORDER = 0;
        if (J2MEUtil.isHTML() || isOpenGL)
        {
            BORDER = MyFontProcessor.defaultCharWidth(font) / 2;
        }
        else if ((AndroidUtil.isAndroid() || J2MEUtil.isJ2SE()) || SWTUtil.isSWT)
        {
            BORDER = MyFontProcessor.defaultCharWidth(font);
        }
        else
        {
            BORDER = MyFontProcessor.defaultCharWidth(font) * 2;
        }
        this.BORDER = BORDER;
        this.heightOffset = this.rectangle.getHeight() - (font.getHeight() * JString.length(BasicPopupMenuPaintable.NAME));
        if (OpenGLFeatureUtil.getInstance().isAnyThreed())
        {
            this.heightOffset -= (font.getHeight() + 2);
            if (AndroidUtil.isAndroid())
            {
                this.heightOffset = font.getHeight();
            }
            else
            {
                this.heightOffset -= (font.getHeight() + 2);
            }
        }
        this.offset = (this.heightOffset >> 1) + (((SWTJOGLProcessor.getInstance().isJOGL()) ? (4) : (0)));
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual void init(Rectangle rectangle)
        {
        this.rectangle = rectangle;
        int32 width = this.rectangle.getWidth();
        int32 height = this.rectangle.getHeight();
        if (J2MEUtil.isJ2ME() || J2MEUtil.isHTML())
        {
        }
        else
        {
            RectangleFilledAnimation rectangleFilledAnimation = ((RectangleFilledAnimation)(Object)(this.animationInterface));
            rectangleFilledAnimation.setWidth(width);
            rectangleFilledAnimation.setHeight(height);
        }
        }
    

        public override void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        GPoint point = this.rectangle.getPoint();
        int32 x = point.getX();
        int32 y = point.getY();
        int32 width = this.rectangle.getWidth();
        int32 height = this.rectangle.getHeight();
        this.animationInterface.paintXY(graphics, x, y);
        this.basicSetColorUtil.setBasicColorP(graphics, this.foregroundBasicColor);
        this.drawStringUtil.paintVerticle(graphics, this.label, x + this.BORDER, y + this.offset, 0);
        graphics.drawRect(x, y, width, height);
        }
    }
}

