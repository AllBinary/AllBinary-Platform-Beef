// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class TechnologyRTSInterfaceImageItem : ABCustomImageItem, UpdateMyFontInterface
    {
        public RTSInterface rtsInterface;
        public PrimitiveLongUtil primitiveLongUtil;
        public String LEVEL;
        public String COST;
        public String DOLLAR;
        public MyFontProcessor myFontProcessor;
        public char16[] costString;
        public int32 costLength;
        public char16[] levelString;
        public int32 levelLength;
        public int32 adjustedCostLabelY;
        public int32 adjustedCostX;
        public int32 adjustedCostY;
        public int32 adjustedLevelX;
        public int32 adjustedLevelY;

        public void jfields_TechnologyRTSInterfaceImageItem()
        {
            this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000);
            this.LEVEL = "Level";
            this.COST = "Cost";
            this.DOLLAR = "$";
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.costString = CharArrayFactory.getInstance().getZeroCharArray();
            this.levelString = CharArrayFactory.getInstance().getZeroCharArray();
        }
    

        public this(String label, Image img, int32 layout, String altText, BasicColor basicColor, RTSInterface rtsInterface) : base(label, img, layout, altText, basicColor, 0)
        {
            this.jfields_TechnologyRTSInterfaceImageItem();
        
        this.rtsInterface = rtsInterface;
        this.update();
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        int32 fontHeight = font.getHeight();
        int32 imageHeight = 0;
        Image image = this.getImage();
        if (!JR.same(image, NullImage.NULL_IMAGE))
        {
            imageHeight = image.getHeight();
        }
        this.adjustedCostLabelY = ((-((this.yOffset))) + imageHeight) - (3 * fontHeight);
        this.adjustedCostY = ((-((this.yOffset))) + imageHeight) - (2 * fontHeight);
        this.adjustedCostX = 2 + (JString.length(this.DOLLAR) * (fontHeight - 1));
        this.adjustedLevelY = ((-((this.yOffset))) + imageHeight) - fontHeight;
        this.adjustedLevelX = 2 + (JString.length(this.LEVEL) * (fontHeight - 1));
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual RTSInterface getRtsInterface()
        {
        return this.rtsInterface;
        }
    

        public virtual void update()
        {
        this.costString = this.primitiveLongUtil.getCharArray(this.getRtsInterface().getUpgradeCost());
        this.levelString = this.primitiveLongUtil.getCharArray(this.getRtsInterface().getLevel());
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        this.myFontProcessor.process(graphics);
        base.paintXY(graphics, x, y);
        int32 xa = x + 2;
        graphics.drawString(this.COST, xa, y + this.adjustedCostLabelY, 0);
        graphics.drawString(this.DOLLAR, xa, y + this.adjustedCostY, 0);
        graphics.drawChars(this.costString, 0, this.costLength, x + this.adjustedCostX, y + this.adjustedCostY, 0);
        graphics.drawString(this.LEVEL, xa, y + this.adjustedLevelY, 0);
        graphics.drawChars(this.levelString, 0, this.levelLength, x + this.adjustedLevelX, y + this.adjustedLevelY, 0);
        }
    }
}

