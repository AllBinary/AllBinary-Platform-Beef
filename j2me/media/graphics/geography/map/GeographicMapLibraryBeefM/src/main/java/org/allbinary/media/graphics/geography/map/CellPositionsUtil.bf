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

    public class CellPositionsUtil
    {
        public BasicArrayList reusableSingleThreadedSurroundingList;
        public int32[][] surroundArray;
        public static CellPositionsUtil instance;

        static this()
        {
            CellPositionsUtil.instance = new CellPositionsUtil();
        }

        public this()
        {
            this.jfields_CellPositionsUtil();
        }

        public void jfields_CellPositionsUtil()
        {
            this.reusableSingleThreadedSurroundingList = new BasicArrayListS(8);
            this.surroundArray = new int32[][] (new int32[] (-1, -1), new int32[] (0, -1), new int32[] (1, -1), new int32[] (-1, 1), new int32[] (0, 1), new int32[] (1, 1), new int32[] (1, 0), new int32[] (-1, 0));
        }
    

        public static CellPositionsUtil getInstance()
        {
        return CellPositionsUtil.instance;
        }
    

        public BasicArrayList getAll(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition topRightGeographicMapCellPosition, int32 columns, int32 rows, BasicArrayList reusableList)
        {
        reusableList.clear();
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        int32 lastColumn = topRightGeographicMapCellPosition.getColumn() + columns;
        int32 lastRow = topRightGeographicMapCellPosition.getRow() + rows;
        if (((columns > 1) && (lastColumn > geographicMapInterface.getAllBinaryTiledLayer().getColumns())) || ((rows > 1) && (lastRow > geographicMapInterface.getAllBinaryTiledLayer().getRows())))
        {
            return reusableList;
        }
        for (int32 rowIndex = 0; rowIndex < rows; rowIndex++)
        {
            for (int32 columnIndex = 0; columnIndex < columns; columnIndex++)
            {
                GeographicMapCellPosition geographicMapCellPosition = geographicMapCellPositionFactory.getAt(topRightGeographicMapCellPosition.getColumn() + columnIndex, topRightGeographicMapCellPosition.getRow() + rowIndex);
                reusableList.add(geographicMapCellPosition);
            }
        }
        return reusableList;
        }
    

        public BasicArrayList getAllSurrounding(BasicGeographicMap geographicMapInterface, BasicArrayList occupyList, BasicArrayList reusableList)
        {
        reusableList.clear();
        for (int32 index = occupyList.size() - 1; index >= 0; index--)
        {
            GeographicMapCellPosition layerGeographicMapCellPosition = ((GeographicMapCellPosition)(Object)(occupyList.get(index)));
            BasicArrayList surroundingGeographicMapCellPositionList = this.getAllSurroundingAt(geographicMapInterface, layerGeographicMapCellPosition, this.reusableSingleThreadedSurroundingList);
            for (int32 index2 = surroundingGeographicMapCellPositionList.size() - 1; index2 >= 0; index2--)
            {
                GeographicMapCellPosition geographicMapCellPosition = ((GeographicMapCellPosition)(Object)(surroundingGeographicMapCellPositionList.get(index2)));
                if ((!(reusableList.contains(geographicMapCellPosition))) && (!(occupyList.contains(geographicMapCellPosition))))
                {
                    reusableList.add(geographicMapCellPosition);
                }
            }
        }
        return reusableList;
        }
    

        public BasicArrayList getAllSurroundingAt(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition layerGeographicMapCellPosition, BasicArrayList reusableSurroundingList)
        {
        reusableSurroundingList.clear();
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int32 row = 0;
        int32 column = 0;
        for (int32 index = 0; index < 8; index++)
        {
            column = layerGeographicMapCellPosition.getColumn() + this.surroundArray[index][0];
            row = layerGeographicMapCellPosition.getRow() + this.surroundArray[index][1];
            if (tiledLayer.isOnTileLayer(column, row))
            {
                GeographicMapCellPosition geographicMapCellPosition = geographicMapCellPositionFactory.getAt(column, row);
                reusableSurroundingList.add(geographicMapCellPosition);
            }
        }
        return reusableSurroundingList;
        }
    }
}

