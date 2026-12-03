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

    public class WaypointInfoHudPaintable : SelectionHudPaintable
    {
        public KeyValueDrawString keyvalueDrawString;
        public PathFindingLayerInterface rtsLayerP;
        public int32 textLine2Y;

        public void jfields_WaypointInfoHudPaintable()
        {
            this.rtsLayerP = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
        }
    

        public this()
        {
            this.jfields_WaypointInfoHudPaintable();
        this.keyvalueDrawString = new KeyValueDrawString("Owner: ", this.textX);
        }
    

        public override void updateMeasurement(Graphics graphics)
        {
        base.updateMeasurement(graphics);
        Font font = graphics.getFont();
        this.textLine2Y = (this.y + font.getHeight());
        }
    

        public override void updateSelectionInfo()
        {
        RTSLayer rtsLayer = ((RTSLayer)(Object)(this.rtsLayerP));
        this.setName(rtsLayer.getName());
        this.setAnimationInterface(rtsLayer.getVerticleBuildAnimationInterface());
        this.keyvalueDrawString.update(rtsLayer.getParentLayer().getName());
        }
    

        public virtual void setRtsLayer(RTSLayer rtsLayer)
        {
        this.rtsLayerP = rtsLayer;
        }
    

        public virtual PathFindingLayerInterface getRtsLayer()
        {
        return this.rtsLayerP;
        }
    

        public override void paint(Graphics graphics)
        {
        base.paint(graphics);
        this.keyvalueDrawString.paint(graphics, this.textLine2Y);
        this.getAnimationInterface().paintXY(graphics, this.imageX, this.y);
        }
    }
}

