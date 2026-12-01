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

    public class GeographicMapCellPosition : CellPosition
    {
        public GPoint point;
        public GPoint midPoint;
    

        public this(int32 column, int32 row, int32 columns, int32 rows, int32 width, int32 height) : base(column, row, columns, rows)
        {
        
        int32 x = this.getColumn() * width;
        int32 y = this.getRow() * height;
        PointFactory pointFactory = PointFactory.getInstance();
        this.point = pointFactory.createXY(x, y);
        this.midPoint = pointFactory.createXY(x + (width >> 1), y + (height >> 1));
        }
    

        public virtual GPoint getPoint()
        {
        return this.point;
        }
    

        public virtual GPoint getMidPoint()
        {
        return this.midPoint;
        }
    

        public virtual void setMidPoint(GPoint midPoint)
        {
        this.midPoint = midPoint;
        }
    }
}

