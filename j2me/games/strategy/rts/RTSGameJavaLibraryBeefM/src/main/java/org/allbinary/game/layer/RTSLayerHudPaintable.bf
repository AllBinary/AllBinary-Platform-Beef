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

    public class RTSLayerHudPaintable : SelectionHudPaintable, UpdateMyFontInterface
    {
        public String[] weaponProperties;
        public CollidableDestroyableDamageableLayer rtsLayer;
        public int32 costY;
        public int32 costY1;
        public int32 fontHeight;
        public static RTSLayerHudPaintable instance;

        static this()
        {
            RTSLayerHudPaintable.instance = new RTSLayerHudPaintable();
        }

        public void jfields_RTSLayerHudPaintable()
        {
            this.weaponProperties = StringUtil.getInstance().getArrayInstance();
            this.rtsLayer = CollidableDestroyableDamageableLayer.getNullInstance();
        }
    

        public static RTSLayerHudPaintable getInstance()
        {
        return RTSLayerHudPaintable.instance;
        }
    

        public this()
        {
            this.jfields_RTSLayerHudPaintable();
        }
    

        public override void updateMeasurement(Graphics graphics)
        {
        base.updateMeasurement(graphics);
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.costY1 = (this.y + ((((int32)this.weaponProperties.Count) + 1) * this.fontHeight));
        if (!(AndroidUtil.isAndroid()))
        {
            this.costY = this.costY1;
        }
        else
        {
            this.costY = (this.y + ((((int32)this.weaponProperties.Count) + 2) * this.fontHeight));
        }
        }
    

        public override void updateSelectionInfo()
        {
        this.setName(this.getRtsLayer().getName());
        BasicWeaponPart partInterface = ((BasicWeaponPart)(Object)(this.getRtsLayer().getPartInterfaceArray()[0]));
        this.weaponProperties = partInterface.getWeaponProperties().toStringArray();
        this.myFontProcessor = this.updateMyFontProcessor;
        }
    

        public override void paint(Graphics graphics)
        {
        base.paint(graphics);
        int32 size = ((int32)this.weaponProperties.Count);
        for (int32 index = 0; index < size; index++)
        {
            graphics.drawString(this.weaponProperties[index], this.textX, this.y + ((index + 1) * this.fontHeight), 0);
        }
        }
    

        public virtual void setRtsLayer(RTSLayer rtsLayer)
        {
        this.rtsLayer = rtsLayer;
        }
    

        public CollidableDestroyableDamageableLayer getRtsLayer()
        {
        return this.rtsLayer;
        }
    }
}

