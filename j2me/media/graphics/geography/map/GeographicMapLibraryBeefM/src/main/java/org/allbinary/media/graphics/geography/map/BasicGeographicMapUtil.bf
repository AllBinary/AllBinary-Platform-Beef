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

    public class BasicGeographicMapUtil
    {
        public LogUtil logUtil;
        public static BasicGeographicMapUtil instance;

        static this()
        {
            BasicGeographicMapUtil.instance = new BasicGeographicMapUtil();
        }

        public this()
        {
            this.jfields_BasicGeographicMapUtil();
        }

        public void jfields_BasicGeographicMapUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static BasicGeographicMapUtil getInstance()
        {
        return BasicGeographicMapUtil.instance;
        }
    

        public virtual int32 getBorderingRow(int32 direction, GeographicMapCellPosition oldGeographicMapCellPosition)
        {
        int32 LOCATION_CHANGE = 1;
        switch (direction)
        {
        case 0:
                return oldGeographicMapCellPosition.getRow();
        case 1:
                return oldGeographicMapCellPosition.getRow();
        case 2:
                return oldGeographicMapCellPosition.getRow() + LOCATION_CHANGE;
        case 3:
                return oldGeographicMapCellPosition.getRow() - LOCATION_CHANGE;
        default:
                { JR.Throw(new JException("Only Four Directions")); return default; }
        }
        }
    

        public virtual int32 getBorderingColumn(int32 direction, GeographicMapCellPosition oldGeographicMapCellPosition)
        {
        int32 LOCATION_CHANGE = 1;
        switch (direction)
        {
        case 0:
                return oldGeographicMapCellPosition.getColumn() - LOCATION_CHANGE;
        case 1:
                return oldGeographicMapCellPosition.getColumn() + LOCATION_CHANGE;
        case 2:
                return oldGeographicMapCellPosition.getColumn();
        case 3:
                return oldGeographicMapCellPosition.getColumn();
        default:
                { JR.Throw(new JException("Only Four Directions")); return default; }
        }
        }
    

        public virtual bool isSameCellPosition(GeographicMapCellPosition fromGeographicMapCellPosition, GeographicMapCellPosition toGeographicMapCellPosition)
        {
        int32 fromColumn = fromGeographicMapCellPosition.getColumn();
        int32 fromRow = fromGeographicMapCellPosition.getRow();
        int32 goColumn = toGeographicMapCellPosition.getColumn();
        int32 goRow = toGeographicMapCellPosition.getRow();
        if ((fromColumn == goColumn) && (fromRow == goRow))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual Layer[] createAllBinaryTiledLayerArray(BasicGeographicMap[] geographicMapInterfaceArray)
        {
        Layer[] tiledLayerArray = new Layer[((int32)geographicMapInterfaceArray.Count)];
        return this.getAllBinaryTiledLayerArray(geographicMapInterfaceArray, tiledLayerArray, 0);
        }
    

        public virtual Layer[] getAllBinaryTiledLayerArray(BasicGeographicMap[] geographicMapInterfaceArray, Layer[] tiledLayerArray, int32 startIndex)
        {
        BasicGeographicMap geographicMapInterface = null;
        int32 size = ((int32)geographicMapInterfaceArray.Count);
        int32 count = 0;
        for (int32 index = size + startIndex; (--index) >= startIndex; )
        {
            geographicMapInterface = geographicMapInterfaceArray[index];
            tiledLayerArray[count++] = geographicMapInterface.getAllBinaryTiledLayer();
        }
        return tiledLayerArray;
        }
    

        public virtual void move(BasicGeographicMap[] geographicMapInterfaceArray, int32 dx, int32 dy)
        {
        BasicGeographicMap geographicMapInterface = null;
        int32 size = ((int32)geographicMapInterfaceArray.Count);
        for (int32 index = size; (--index) >= 0; )
        {
            geographicMapInterface = geographicMapInterfaceArray[index];
            geographicMapInterface.getAllBinaryTiledLayer().moveDXY(dx, dy);
        }
        }
    

        public virtual void setPosition(BasicGeographicMap[] geographicMapInterfaceArray, int32 x, int32 y)
        {
        BasicGeographicMap geographicMapInterface = null;
        int32 size = ((int32)geographicMapInterfaceArray.Count);
        for (int32 index = size; (--index) >= 0; )
        {
            geographicMapInterface = geographicMapInterfaceArray[index];
            geographicMapInterface.getAllBinaryTiledLayer().setPosition(x, y, geographicMapInterface.getAllBinaryTiledLayer().getZP());
        }
        }
    }
}

