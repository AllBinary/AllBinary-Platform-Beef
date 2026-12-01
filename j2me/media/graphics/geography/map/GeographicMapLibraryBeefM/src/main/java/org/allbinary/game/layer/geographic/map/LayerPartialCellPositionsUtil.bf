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

    public class LayerPartialCellPositionsUtil
    {
        public static LayerPartialCellPositionsUtil instance;

        static this()
        {
            LayerPartialCellPositionsUtil.instance = new LayerPartialCellPositionsUtil();
        }

        public this()
        {
        }
    

        public BasicArrayList getAll(BasicGeographicMap geographicMapInterface, AllBinaryLayer layerInterface, BasicArrayList reusableList)
        {
        reusableList.clear();
        GeographicMapCellPosition topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP(), layerInterface.getYP());
        GeographicMapCellPosition topRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + layerInterface.getWidth(), layerInterface.getYP());
        GeographicMapCellPosition bottomLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP(), layerInterface.getYP() + layerInterface.getHeight());
        GeographicMapCellPosition bottomRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + layerInterface.getWidth(), layerInterface.getYP() + layerInterface.getHeight());
        if (!JR.same(topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        {
            reusableList.add(topLeftGeographicMapCellPosition);
        }
        if ((!JR.same(topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!JR.same(topLeftGeographicMapCellPosition, topRightGeographicMapCellPosition)))
        {
            reusableList.add(topRightGeographicMapCellPosition);
        }
        if ((!JR.same(bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!(reusableList.contains(bottomLeftGeographicMapCellPosition))))
        {
            reusableList.add(bottomLeftGeographicMapCellPosition);
        }
        if ((!JR.same(bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!(reusableList.contains(bottomRightGeographicMapCellPosition))))
        {
            reusableList.add(bottomRightGeographicMapCellPosition);
        }
        return reusableList;
        }
    

        public BasicArrayList getAllDXY(BasicGeographicMap geographicMapInterface, AllBinaryLayer layerInterface, int32 dx, int32 dy, BasicArrayList reusableList)
        {
        reusableList.clear();
        GeographicMapCellPosition topLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + dx, layerInterface.getYP() + dy);
        GeographicMapCellPosition topRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow((layerInterface.getXP() + layerInterface.getWidth()) + dx, layerInterface.getYP() + dy);
        GeographicMapCellPosition bottomLeftGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(layerInterface.getXP() + dx, (layerInterface.getYP() + layerInterface.getHeight()) + dy);
        GeographicMapCellPosition bottomRightGeographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow((layerInterface.getXP() + layerInterface.getWidth()) + dx, (layerInterface.getYP() + layerInterface.getHeight()) + dy);
        if (!JR.same(topLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        {
            reusableList.add(topLeftGeographicMapCellPosition);
        }
        if ((!JR.same(topRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!JR.same(topLeftGeographicMapCellPosition, topRightGeographicMapCellPosition)))
        {
            reusableList.add(topRightGeographicMapCellPosition);
        }
        if ((!JR.same(bottomLeftGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!(reusableList.contains(bottomLeftGeographicMapCellPosition))))
        {
            reusableList.add(bottomLeftGeographicMapCellPosition);
        }
        if ((!JR.same(bottomRightGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION)) && (!(reusableList.contains(bottomRightGeographicMapCellPosition))))
        {
            reusableList.add(bottomRightGeographicMapCellPosition);
        }
        return reusableList;
        }
    

        public static LayerPartialCellPositionsUtil getInstance()
        {
        return LayerPartialCellPositionsUtil.instance;
        }
    }
}

