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

    public class RTSLayerCompositePaintable : Paintable
    {
        public String upgradeCost;
        public String downGradeCost;
        public String UPGRADE;
        public String DOWNGRADE;
        public UpgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable;

        public void jfields_RTSLayerCompositePaintable()
        {
            this.upgradeCost = StringUtil.getInstance().EMPTY_STRING;
            this.downGradeCost = StringUtil.getInstance().EMPTY_STRING;
            this.UPGRADE = "Up: $";
            this.DOWNGRADE = "Down: $-";
        }
    

        public this(UpgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable)
        {
            this.jfields_RTSLayerCompositePaintable();
        this.upgradableRTSLayerHudPaintable = upgradableRTSLayerHudPaintable;
        }
    

        public virtual void update(RTSLayer rtsLayer)
        {
        if (rtsLayer.isUpgradeable())
        {
            this.setUpgradeCost(JR.toString(new StringMaker().append_(this.UPGRADE).appendint(((int32)(rtsLayer.getUpgradeCost())))));
        }
        else
        {
            this.setUpgradeCost(StringUtil.getInstance().EMPTY_STRING);
        }
        if (rtsLayer.isDowngradeable())
        {
            this.setDownGradeCost(JR.toString(new StringMaker().append_(this.DOWNGRADE).appendint(rtsLayer.getDowngradeCost())));
        }
        else
        {
            this.setDownGradeCost(StringUtil.getInstance().EMPTY_STRING);
        }
        }
    

        public override void paint(Graphics graphics)
        {
        graphics.drawString(this.getDownGradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY1, 0);
        graphics.drawString(this.getUpgradeCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0);
        }
    

        public virtual void setUpgradeCost(String upgradeCost)
        {
        this.upgradeCost = upgradeCost;
        }
    

        public virtual String getUpgradeCost()
        {
        return this.upgradeCost;
        }
    

        public virtual void setDownGradeCost(String downGradeCost)
        {
        this.downGradeCost = downGradeCost;
        }
    

        public virtual String getDownGradeCost()
        {
        return this.downGradeCost;
        }
    }
}

