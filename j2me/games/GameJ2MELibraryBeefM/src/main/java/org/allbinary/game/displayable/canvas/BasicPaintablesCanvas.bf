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

    public class BasicPaintablesCanvas : GameCommandCanvas
    {
        public Paintable[] paintableArray;
        public ColorFillBasePaintable colorFillPaintable;
    

        public this(CommandListener cmdListener, String name, AllBinaryGameLayerManager allBinaryGameLayerManager, Paintable[] paintableArray) : base(cmdListener, name, allBinaryGameLayerManager.getBackgroundBasicColor(), allBinaryGameLayerManager.getForegroundBasicColor())
        {
        
        this.paintableArray = paintableArray;
        this.colorFillPaintable = ColorFillPaintableFactory.getInstance().getInstance(allBinaryGameLayerManager.getBackgroundBasicColor(), false);
        }
    

        public override void paint(Graphics graphics)
        {
        this.colorFillPaintable.paint(graphics);
        graphics.setColor(this.foregroundColor);
        for (int32 index = ((int32)this.paintableArray.Count) - 1; index >= 0; index--)
        {
            this.paintableArray[index].paint(graphics);
        }
        base.paint(graphics);
        }
    }
}

