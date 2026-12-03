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

    public class GeologicalResourceInfoHudPaintable : WaypointInfoHudPaintable
    {
        public KeyValueDrawCharArray keyvalueDrawString;
        public int32 fontHeight;
        public const String RESOURCES = "Resources: ";

        public void jfields_GeologicalResourceInfoHudPaintable()
        {
            this.fontHeight = 0;
        }
    

        public this()
        {
            this.jfields_GeologicalResourceInfoHudPaintable();
        this.keyvalueDrawString = new KeyValueDrawCharArray(GeologicalResourceInfoHudPaintable.RESOURCES, this.textX);
        }
    

        public override void updateMeasurement(Graphics graphics)
        {
        base.updateMeasurement(graphics);
        Font font = graphics.getFont();
        this.fontHeight = (2 * font.getHeight());
        }
    

        public override void updateSelectionInfo()
        {
        base.updateSelectionInfo();
        RTSLayer rtsLayer = ((RTSLayer)(Object)(this.rtsLayerP));
        BasicArrayList list = rtsLayer.geographicMapCellPositionAreaBase.getOccupyingGeographicMapCellPositionList();
        int32 total = 0;
        for (int32 index = list.size(); (--index) >= 0; )
        {
            GeologicalGeographicMapCellPosition geographicMapCellPosition = ((GeologicalGeographicMapCellPosition)(Object)(list.get(index)));
            total += geographicMapCellPosition.getGeologicalResource().getTotal();
        }
        this.keyvalueDrawString.update(this.getPrimitiveLongUtil().getCharArray(total), this.getPrimitiveLongUtil().getCurrentTotalDigits());
        }
    

        public override void paint(Graphics graphics)
        {
        base.paint(graphics);
        this.keyvalueDrawString.paint(graphics, (this.y + this.fontHeight));
        }
    }
}

