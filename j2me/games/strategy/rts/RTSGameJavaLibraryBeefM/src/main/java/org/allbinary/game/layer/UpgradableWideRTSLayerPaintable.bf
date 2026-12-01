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

    public class UpgradableWideRTSLayerPaintable : RTSLayerCompositePaintable
    {
        public String cost;

        public void jfields_UpgradableWideRTSLayerPaintable()
        {
            this.cost = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(UpgradableRTSLayerHudPaintable upgradableRTSLayerHudPaintable) : base(upgradableRTSLayerHudPaintable)
        {
            this.jfields_UpgradableWideRTSLayerPaintable();
        
        }
    

        public override void update(RTSLayer rtsLayer)
        {
        base.update(rtsLayer);
        this.setCost(JR.toString(new StringMaker().append_(this.getUpgradeCost()).append_(CommonSeps.getInstance().SPACE).append_(this.getDownGradeCost())));
        }
    

        public override void paint(Graphics graphics)
        {
        graphics.drawString(this.getCost(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0);
        }
    

        public virtual void setCost(String cost)
        {
        this.cost = cost;
        }
    

        public virtual String getCost()
        {
        return this.cost;
        }
    }
}

