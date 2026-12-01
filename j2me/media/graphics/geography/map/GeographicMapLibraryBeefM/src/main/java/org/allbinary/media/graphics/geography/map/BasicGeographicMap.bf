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

    public class BasicGeographicMap : SimpleGeographicMap, GeographicMapInterface
    {
        public MathUtil mathUtil;
        public BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
        public GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface;
        public GeographicMapCellTypeFactory geographicMapCellTypeFactory;
        public static BasicGeographicMap[] NULL_BASIC_GEOGRAPHIC_MAP_ARRAY;

        static this()
        {
            BasicGeographicMap.NULL_BASIC_GEOGRAPHIC_MAP_ARRAY = new BasicGeographicMap[0];
        }

        public void jfields_BasicGeographicMap()
        {
            this.mathUtil = MathUtil.getInstance();
        }
    

        public this(Object id, String name, int32[] cellTypeIdToGeographicMapCellType, AllBinaryTiledLayer tiledLayer, BasicColor foregroundBasicColor, BasicColor backgroundBasicColor, GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory geographicMapCellTypeFactory) : base(id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)
        {
            this.jfields_BasicGeographicMap();
        
        this.geographicMapCellPositionFactoryInterface = geographicMapCellPositionFactoryInterface;
        this.geographicMapCellPositionFactory = geographicMapCellPositionBaseFactory.getInstance(this);
        this.geographicMapCellTypeFactory = geographicMapCellTypeFactory;
        }
    

        public virtual GeographicMapCellPosition getCellPosition(int32 direction, GeographicMapCellPosition oldGeographicMapCellPosition)
        {
        switch (direction)
        {
        case 0:
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() - 1, oldGeographicMapCellPosition.getRow());
        case 1:
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() + 1, oldGeographicMapCellPosition.getRow());
        case 2:
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() - 1);
        case 3:
                return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() + 1);
        default:
                { JR.Throw(new JException("Only Four Directions")); return default; }
        }
        }
    

        public virtual GeographicMapCellPosition getCellPositionNoThrow(int32 direction, GeographicMapCellPosition oldGeographicMapCellPosition)
        {
        switch (direction)
        {
        case 0:
                if ((oldGeographicMapCellPosition.getColumn() - 1) >= 0)
                {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() - 1, oldGeographicMapCellPosition.getRow());
                }
                else
                {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
            fallthrough;
        case 1:
                if ((oldGeographicMapCellPosition.getColumn() + 1) < this.getAllBinaryTiledLayer().getColumns())
                {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn() + 1, oldGeographicMapCellPosition.getRow());
                }
                else
                {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
            fallthrough;
        case 2:
                if ((oldGeographicMapCellPosition.getRow() - 1) >= 0)
                {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() - 1);
                }
                else
                {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
            fallthrough;
        case 3:
                if ((oldGeographicMapCellPosition.getRow() + 1) < this.getAllBinaryTiledLayer().getRows())
                {
                    return this.geographicMapCellPositionFactory.getAt(oldGeographicMapCellPosition.getColumn(), oldGeographicMapCellPosition.getRow() + 1);
                }
                else
                {
                    return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                }
            fallthrough;
        default:
                return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        }
    

        public virtual bool isOfFourDirections(GeographicMapCellPosition oldGeographicMapCellPosition, GeographicMapCellPosition newGeographicMapCellPosition)
        {
        for (int32 index = 0; index < 4; index++)
        {
            if (JR.same(newGeographicMapCellPosition, this.getCellPositionNoThrow(index, oldGeographicMapCellPosition)))
            {
                return true;
            }
        }
        return false;
        }
    

        public virtual GeographicMapCellPosition getCellPositionAtXY(int32 x, int32 y)
        {
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int32 i_column = this.mathUtil.abs(x / allBinaryTiledLayer.getCellHeight());
        int32 i_row = this.mathUtil.abs(y / allBinaryTiledLayer.getCellWidth());
        return this.geographicMapCellPositionFactory.getAt(i_column, i_row);
        }
    

        public virtual GeographicMapCellPosition getCellPositionAtXYNoThrow(int32 x, int32 y)
        {
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int32 i_column = this.mathUtil.abs(x / allBinaryTiledLayer.getCellHeight());
        int32 i_row = this.mathUtil.abs(y / allBinaryTiledLayer.getCellWidth());
        if ((allBinaryTiledLayer.getColumns() > i_column) && (allBinaryTiledLayer.getRows() > i_row))
        {
            {
                return this.geographicMapCellPositionFactory.getAt(i_column, i_row);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            }
        }
        else
        {
            return SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        }
        }
    

        public virtual bool isOnMap(GeographicMapCellPosition geographicMapCellPosition)
        {
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int32 i_column = geographicMapCellPosition.getColumn();
        int32 i_row = geographicMapCellPosition.getRow();
        if ((allBinaryTiledLayer.getColumns() > i_column) && (allBinaryTiledLayer.getRows() > i_row))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual BasicArrayList getCellPositionAtNoThrow(int32 x, int32 y, int32 x2, int32 y2, BasicArrayList geographicMapCellPositionList)
        {
        geographicMapCellPositionList.clear();
        AllBinaryTiledLayer allBinaryTiledLayer = this.getAllBinaryTiledLayer();
        int32 i_columnMin = this.mathUtil.abs(x / allBinaryTiledLayer.getCellHeight());
        int32 i_rowMin = this.mathUtil.abs(y / allBinaryTiledLayer.getCellWidth());
        int32 i_columnMax = this.mathUtil.abs(x2 / allBinaryTiledLayer.getCellHeight()) + 1;
        int32 i_rowMax = this.mathUtil.abs(y2 / allBinaryTiledLayer.getCellWidth()) + 1;
        for (int32 columnIndex = i_columnMin; columnIndex < i_columnMax; columnIndex++)
        {
            for (int32 rowIndex = i_rowMin; rowIndex < i_rowMax; rowIndex++)
            {
                if ((allBinaryTiledLayer.getColumns() > columnIndex) && (allBinaryTiledLayer.getRows() > rowIndex))
                {
                    geographicMapCellPositionList.add(this.geographicMapCellPositionFactory.getAt(columnIndex, rowIndex));
                }
            }
        }
        return geographicMapCellPositionList;
        }
    

        public virtual bool getCellPositionsAt(Layer layer, GeographicMapCellPosition[][] currentCellPositionArray, GeographicMapCellPosition[][] cellPositionArray)
        {
        bool hasChanged = false;
        int32 size = ((int32)cellPositionArray.Count);
        int32 size2 = ((int32)cellPositionArray[0].Count);
        int32 xPortion = layer.getXP() / (size - 1);
        int32 yPortion = layer.getYP() / (size - 1);
        for (int32 index = 0; index < size; index++)
        {
            for (int32 index2 = 0; index2 < size2; index2++)
            {
                int32 x = xPortion * index;
                int32 y = yPortion * index;
                cellPositionArray[index][index2] = this.getCellPositionAtXY(x, y);
                if (currentCellPositionArray[index][index2] != cellPositionArray[index][index2])
                {
                    hasChanged = true;
                }
            }
        }
        return hasChanged;
        }
    

        public virtual GeographicMapCellType getCellTypeAtXY(int32 x, int32 y)
        {
        GeographicMapCellPosition cellPosition = this.getCellPositionAtXY(x, y);
        return this.getCellTypeAt(cellPosition);
        }
    

        public virtual BasicGeographicMapCellPositionFactory getGeographicMapCellPositionFactory()
        {
        return this.geographicMapCellPositionFactory;
        }
    

        public virtual GeographicMapCellPositionFactoryInterface getGeographicMapCellPositionFactoryInterface()
        {
        return this.geographicMapCellPositionFactoryInterface;
        }
    

        public virtual GeographicMapCellTypeFactory getGeographicMapCellTypeFactory()
        {
        return this.geographicMapCellTypeFactory;
        }
    

        public override Object getId()
        {
        return base.getId();
        }
    

        public override String getName()
        {
        return base.getName();
        }
    

        public override void reset()
        {
        base.reset();
        }
    

        public override AllBinaryTiledLayer getAllBinaryTiledLayer()
        {
        return base.getAllBinaryTiledLayer();
        }
    

        public override int32 getCellTypeFromMapCellTypeInt(int32 cellTypeId)
        {
        return base.getCellTypeFromMapCellTypeInt(cellTypeId);
        }
    

        public override GeographicMapCellType getCellTypeAt(GeographicMapCellPosition cellPosition)
        {
        return base.getCellTypeAt(cellPosition);
        }
    

        public override BasicColor getForegroundBasicColor()
        {
        return base.getForegroundBasicColor();
        }
    

        public override BasicColor getBackgroundBasicColor()
        {
        return base.getBackgroundBasicColor();
        }
    }
}

