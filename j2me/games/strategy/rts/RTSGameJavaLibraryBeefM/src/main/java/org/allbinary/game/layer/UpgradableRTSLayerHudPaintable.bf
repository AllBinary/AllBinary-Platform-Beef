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

    public class UpgradableRTSLayerHudPaintable : SelectionHudPaintable
    {
        public String PERCENT;
        public CollidableDestroyableDamageableLayer rtsLayer;
        public int32 costY;
        public int32 costY1;
        public int32 percentCompleteX2;
        public RTSLayerCompositePaintable rtsLayerCompositePaintableLateInit;
        public int32 charHeight;
        public int32 charWidth;
        public int32 percentComplete;
        public int32 percentCompleteX;
        public char16[] percentCompleteArray;
        public int32 currentTotalDigits;
        public static UpgradableRTSLayerHudPaintable instance;

        static this()
        {
            UpgradableRTSLayerHudPaintable.instance = new UpgradableRTSLayerHudPaintable();
        }

        public void jfields_UpgradableRTSLayerHudPaintable()
        {
            this.PERCENT = "%";
            this.rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance();
            this.percentCompleteArray = CharArrayFactory.getInstance().getZeroCharArray();
        }
    

        public static UpgradableRTSLayerHudPaintable getInstance()
        {
        return UpgradableRTSLayerHudPaintable.instance;
        }
    

        public this()
        {
            this.jfields_UpgradableRTSLayerHudPaintable();
        }
    

        public override void updateMeasurement(Graphics graphics)
        {
        base.updateMeasurement(graphics);
        Font font = graphics.getFont();
        this.charHeight = font.getHeight();
        this.charWidth = MyFontProcessor.defaultCharWidth(font);
        }
    

        public override void update()
        {
        base.update();
        CommonButtons commonButtons = CommonButtons.getInstance();
        this.costY = (this.y + commonButtons.STANDARD_BUTTON_SIZE);
        this.costY1 = ((this.y + commonButtons.STANDARD_BUTTON_SIZE) - this.charHeight);
        this.percentCompleteX2 = (this.imageX + commonButtons.STANDARD_BUTTON_SIZE) - this.charWidth;
        DisplayInfoSingleton displayInfoSingleton = DisplayInfoSingleton.getInstance();
        if (displayInfoSingleton.getLastWidth() > 320)
        {
            this.rtsLayerCompositePaintableLateInit = new UpgradableWideRTSLayerPaintable(this);
        }
        else
        {
            this.rtsLayerCompositePaintableLateInit = new RTSLayerCompositePaintable(this);
        }
        }
    

        public override void updateSelectionInfo()
        {
        RTSLayer rtsLayer = ((RTSLayer)(Object)(this.getRtsLayer()));
        this.rtsLayerCompositePaintableLateInit.update(rtsLayer);
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface());
        this.setName(rtsLayer.getName());
        }
    

        public override void updateInfo()
        {
        RTSLayer rtsLayer = ((RTSLayer)(Object)(this.getRtsLayer()));
        this.percentComplete = rtsLayer.getPercentComplete();
        if (this.percentComplete < 10)
        {
            this.percentCompleteX = 32;
        }
        else if (this.percentComplete < 100)
        {
            this.percentCompleteX = 24;
        }
        else
        {
            this.percentCompleteX = 16;
        }
        this.percentCompleteArray = this.getPrimitiveLongUtil().getCharArray(this.percentComplete);
        this.currentTotalDigits = this.getPrimitiveLongUtil().getCurrentTotalDigits();
        }
    

        public override void paint(Graphics graphics)
        {
        base.paint(graphics);
        this.rtsLayerCompositePaintableLateInit.paint(graphics);
        graphics.drawChars(this.percentCompleteArray, 0, this.currentTotalDigits, this.imageX + this.percentCompleteX, this.costY, 0);
        graphics.drawString(this.PERCENT, this.percentCompleteX2, this.costY, 0);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
        }
    

        public virtual void setRtsLayer(RTSLayer rtsLayer)
        {
        this.rtsLayer = rtsLayer;
        }
    

        public virtual CollidableDestroyableDamageableLayer getRtsLayer()
        {
        return this.rtsLayer;
        }
    }
}

