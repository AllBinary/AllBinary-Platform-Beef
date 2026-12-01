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

    public class GeographicMapCellPositionEventUtil
    {
        public GeographicMapCellPositionEvent geographicMapCellPositionEvent;
        public GeographicMapCellPositionEventHandler geographicMapCellPositionEventHandler;

        public void jfields_GeographicMapCellPositionEventUtil()
        {
            this.geographicMapCellPositionEventHandler = GeographicMapCellPositionEventHandler.getInstance();
        }
    

        public this(Object anyType)
        {
            this.jfields_GeographicMapCellPositionEventUtil();
        this.geographicMapCellPositionEvent = new GeographicMapCellPositionEvent(anyType, CellPositionFactory.getInstance().NONE);
        }
    

        public virtual void update(GeographicMapCellPositionTracking geographicMapCellPositionTracking)
        {
        this.geographicMapCellPositionEvent.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition());
        this.geographicMapCellPositionEventHandler.fireEvent(this.geographicMapCellPositionEvent);
        }
    

        public virtual void remove(GeographicMapCellPositionTracking geographicMapCellPositionTracking)
        {
        this.geographicMapCellPositionEvent.setGeographicMapCellPosition(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition());
        this.geographicMapCellPositionEventHandler.fireRemoveEvent(this.geographicMapCellPositionEvent);
        }
    }
}

