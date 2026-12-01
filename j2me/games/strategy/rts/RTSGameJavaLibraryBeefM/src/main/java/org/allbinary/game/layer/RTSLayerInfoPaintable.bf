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

    public class RTSLayerInfoPaintable : InitUpdatePaintable
    {
        public InitUpdatePaintable initUpdatePaintable;

        public void jfields_RTSLayerInfoPaintable()
        {
            this.initUpdatePaintable = NullInitUpdatePaintable.getInstance();
        }
    

        public this()
        {
            this.jfields_RTSLayerInfoPaintable();
        }
    

        public override void update()
        {
        this.initUpdatePaintable.update();
        }
    

        public override void paint(Graphics graphics)
        {
        this.initUpdatePaintable.paint(graphics);
        }
    

        public virtual void updateRTSLayerInfoInit(InitUpdatePaintable hudPaintable)
        {
        this.initUpdatePaintable = hudPaintable;
        }
    

        public virtual void updateRTSLayerInfoSelection(SelectionHudPaintable hudPaintable)
        {
        hudPaintable.updateSelectionInfo();
        this.initUpdatePaintable = hudPaintable;
        }
    }
}

