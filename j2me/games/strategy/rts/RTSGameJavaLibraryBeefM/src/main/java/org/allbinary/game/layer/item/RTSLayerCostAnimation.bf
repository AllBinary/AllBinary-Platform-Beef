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

    public class RTSLayerCostAnimation : Animation, TechEventListenerInterface, UpdateMyFontInterface
    {
        public LogUtil logUtil;
        public PrimitiveLongUtil primitiveLongUtil;
        public String DOLLAR;
        public Image image;
        public CostLayerInterfaceFactoryInterface layerInterfaceFactoryInterface;
        public MyFontProcessor myFontProcessor;
        public char16[] costString;
        public int32 len;
        public int32 adjustedCostX;
        public int32 fontHeight;

        public void jfields_RTSLayerCostAnimation()
        {
            this.logUtil = LogUtil.getInstance();
            this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(10000);
            this.DOLLAR = "$";
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.costString = NullUtil.getInstance().NULL_CHAR_ARRAY;
            this.fontHeight = 0;
        }
    

        public this(Image image, CostLayerInterfaceFactoryInterface layerInterfaceFactoryInterface)
        {
            this.jfields_RTSLayerCostAnimation();
        this.image = image;
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface;
        this.update();
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.adjustedCostX = font.stringWidth(this.DOLLAR);
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual void onEvent(AllBinaryEventObject event)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onTechEvent(AllBinaryEventObject event)
        {
        {
            this.update();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "onTechEvent", e);
        }
        }
    

        public virtual void update()
        {
        this.len = 0;
        this.costString = this.primitiveLongUtil.getCharArray(this.layerInterfaceFactoryInterface.getCost());
        this.len = this.primitiveLongUtil.getCurrentTotalDigits();
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        this.myFontProcessor.process(graphics);
        base.paintXY(graphics, x, y);
        int32 adjustedCostY = this.image.getHeight() - this.fontHeight;
        int32 xa = x + 2;
        graphics.drawString(this.DOLLAR, xa, y + adjustedCostY, 0);
        graphics.drawChars(this.costString, 0, this.len, x + this.adjustedCostX, y + adjustedCostY, 0);
        }
    }
}

