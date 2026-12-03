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

    public class GeographicMapCellPositionEvent : AllBinaryEventObject
    {
        public CellPosition geographicMapCellPosition;

        public void jfields_GeographicMapCellPositionEvent()
        {
            this.geographicMapCellPosition = CellPositionFactory.getInstance().NONE;
        }
    

        public this(Object anyType, CellPosition geographicMapCellPosition) : base(anyType)
        {
            this.jfields_GeographicMapCellPositionEvent();
        
        this.geographicMapCellPosition = geographicMapCellPosition;
        }
    

        public virtual void init(Object anyType)
        {
        this.setSource(anyType);
        }
    

        public virtual void setGeographicMapCellPosition(GeographicMapCellPosition geographicMapCellPosition)
        {
        this.geographicMapCellPosition = geographicMapCellPosition;
        }
    

        public virtual GeographicMapCellPosition getGeographicMapCellPosition()
        {
        return ((GeographicMapCellPosition)(Object)(this.geographicMapCellPosition));
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("CellPositionEvent: ");
        stringBuffer.append_("\nGeographicMapCellPosition: ");
        stringBuffer.append_(StringUtil.getInstance().toString(this.getGeographicMapCellPosition()));
        return JR.toString(stringBuffer);
        }
    }
}

