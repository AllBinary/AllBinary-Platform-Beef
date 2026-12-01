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

    public interface GeographicMapInterface
    {
        Object getId();
        String getName();
        void reset();
        AllBinaryTiledLayer getAllBinaryTiledLayer();
        bool getCellPositionsAt(Layer layer, GeographicMapCellPosition[][] currentCellPositionArray, GeographicMapCellPosition[][] cellPositionArray);
        GeographicMapCellPosition getCellPositionAtXY(int32 x, int32 y);
        GeographicMapCellPosition getCellPositionAtXYNoThrow(int32 x, int32 y);
        int32 getCellTypeFromMapCellTypeInt(int32 cellTypeId);
        GeographicMapCellType getCellTypeAtXY(int32 x, int32 y);
        GeographicMapCellType getCellTypeAt(GeographicMapCellPosition geographicMapCellPosition);
        BasicGeographicMapCellPositionFactory getGeographicMapCellPositionFactory();
        GeographicMapCellPositionFactoryInterface getGeographicMapCellPositionFactoryInterface();
        BasicColor getForegroundBasicColor();
        BasicColor getBackgroundBasicColor();
    }
}

