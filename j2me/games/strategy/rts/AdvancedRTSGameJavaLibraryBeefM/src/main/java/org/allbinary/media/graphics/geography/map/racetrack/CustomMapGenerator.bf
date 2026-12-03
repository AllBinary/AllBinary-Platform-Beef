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

    public class CustomMapGenerator : CustomMapGeneratorBase
    {
        public int32[][] customMapArray;
        public RaceTrackGeographicMap raceTrackGeographicMap;
        public GeographicMapCellTypeFactory geographicMapCellTypeFactory;
        public DropCellPositionHistory dropCellPositionHistory;

        public void jfields_CustomMapGenerator()
        {
            this.dropCellPositionHistory = DropCellPositionHistory.getInstance();
        }
    

        public this(RaceTrackGeographicMap raceTrackGeographicMap)
        {
            this.jfields_CustomMapGenerator();
        this.raceTrackGeographicMap = raceTrackGeographicMap;
        this.geographicMapCellTypeFactory = this.raceTrackGeographicMap.getGeographicMapCellTypeFactory();
        int32[][] mapArray = raceTrackGeographicMap.getRaceTrackData().getMapArray();
        int32 size2 = ((int32)mapArray[0].Count);
        this.customMapArray = JR.newArray2<int32>(((int32)mapArray.Count), size2);
        if ((((int32)mapArray.Count) != ((int32)this.customMapArray.Count)) || (((int32)mapArray[0].Count) != ((int32)this.customMapArray[0].Count)))
        {
            { JR.Throw(new JException("Array Incorrect")); return; }
        }
        }
    

        public override void copyMapIntoCustomMap()
        {
        int32[][] mapArray = this.raceTrackGeographicMap.getRaceTrackData().getMapArray();
        int32 startIndex2 = ((int32)mapArray[0].Count) - 1;
        for (int32 index = ((int32)mapArray.Count) - 1; index >= 0; index--)
        {
            for (int32 index2 = startIndex2; index2 >= 0; index2--)
            {
                this.customMapArray[index][index2] = this.getCustomType(index2, index, mapArray[index][index2]);
            }
        }
        }
    

        public override int32 getCustomType(int32 column, int32 row, int32 currentType)
        {
        int32 emptyType = this.geographicMapCellTypeFactory.getEmptyType();
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.raceTrackGeographicMap.getGeographicMapCellPositionFactory();
        CellPosition cellPosition = geographicMapCellPositionFactory.getAt(column, row);
        if (this.dropCellPositionHistory.isCellPositionWithDrop(cellPosition))
        {
            AllBinaryLayer layer = this.dropCellPositionHistory.getLayerInterface(cellPosition);
            if (JR.same(layer, AllBinaryLayer.NULL_ALLBINARY_LAYER))
            {
                return emptyType;
            }
            AdvancedRTSGameLayer rtsLayer = ((AdvancedRTSGameLayer)(Object)(layer));
            if (!((rtsLayer.getType() == WaypointLayer.getStaticType())))
            {
                return emptyType;
            }
        }
        return currentType;
        }
    

        public override int32[][] getCustomMapArray()
        {
        return this.customMapArray;
        }
    }
}

