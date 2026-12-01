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

    public class LayerCoveringCellPositionsUtil
    {
        public CellPositionsUtil cellPositionsUtil;
        public static LayerCoveringCellPositionsUtil instance;

        static this()
        {
            LayerCoveringCellPositionsUtil.instance = new LayerCoveringCellPositionsUtil();
        }

        public this()
        {
            this.jfields_LayerCoveringCellPositionsUtil();
        }

        public void jfields_LayerCoveringCellPositionsUtil()
        {
            this.cellPositionsUtil = CellPositionsUtil.getInstance();
        }
    

        public static LayerCoveringCellPositionsUtil getInstance()
        {
        return LayerCoveringCellPositionsUtil.instance;
        }
    

        public BasicArrayList getAllXY(BasicGeographicMap geographicMapInterface, AllBinaryLayer layerInterface, int32 x, int32 y, BasicArrayList reusableList)
        {
        GeographicMapCellPosition topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y);
        return this.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, layerInterface, reusableList);
        }
    

        public BasicArrayList getAll(BasicGeographicMap geographicMapInterface, GeographicMapCellPosition topLeftGeographicMapCellPosition, AllBinaryLayer layerInterface, BasicArrayList reusableList)
        {
        reusableList.clear();
        int32 columns = layerInterface.getWidth() / geographicMapInterface.getAllBinaryTiledLayer().getCellWidth();
        int32 rows = layerInterface.getHeight() / geographicMapInterface.getAllBinaryTiledLayer().getCellHeight();
        if (columns == 0)
        {
            columns = 1;
        }
        if (rows == 0)
        {
            rows = 1;
        }
        return this.cellPositionsUtil.getAll(geographicMapInterface, topLeftGeographicMapCellPosition, columns, rows, reusableList);
        }
    }
}

