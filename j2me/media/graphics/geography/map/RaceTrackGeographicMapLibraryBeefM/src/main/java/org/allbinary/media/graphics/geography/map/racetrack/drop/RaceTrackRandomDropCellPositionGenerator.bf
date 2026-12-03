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

    public class RaceTrackRandomDropCellPositionGenerator : RaceTrackDropCellPositionGenerator
    {
        public MyRandomFactory myRandomFactory;
        public int32 cellsPerRowOrColumn;
        public int32 totalCells;
        public int32[] rowArray;
        public int32[] columnArray;
        public int32 cellWidth;
        public int32 cellHeight;
        public static RaceTrackRandomDropCellPositionGenerator SINGLETON;

        static this()
        {
            RaceTrackRandomDropCellPositionGenerator.SINGLETON = new RaceTrackRandomDropCellPositionGenerator();
        }

        public void jfields_RaceTrackRandomDropCellPositionGenerator()
        {
            this.myRandomFactory = MyRandomFactory.getInstance();
            this.cellsPerRowOrColumn = 3;
            this.totalCells = this.cellsPerRowOrColumn * this.cellsPerRowOrColumn;
            this.rowArray = new int32[] (0, 1, 2, 0, 1, 2, 0, 1, 2);
            this.columnArray = new int32[] (0, 0, 0, 1, 1, 1, 2, 2, 2);
        }
    

        public static RaceTrackRandomDropCellPositionGenerator getInstance()
        {
        return RaceTrackRandomDropCellPositionGenerator.SINGLETON;
        }
    

        public this()
        {
            this.jfields_RaceTrackRandomDropCellPositionGenerator();
        }
    

        public override void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
        {
        base.update(allBinaryGameLayerManager, geographicMapInterface);
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.cellWidth = tiledLayer.getCellWidth() / this.cellsPerRowOrColumn;
        this.cellHeight = tiledLayer.getCellHeight() / this.cellsPerRowOrColumn;
        }
    

        public override void drop(AllBinaryLayerManager allBinaryLayerManager, int32 index)
        {
        GeographicMapCellPosition geographicMapCellPosition = ((GeographicMapCellPosition)(Object)(this.list.get(index)));
        GPoint point = geographicMapCellPosition.getPoint();
        int32 randomCell = this.myRandomFactory.getAbsoluteNextInt(this.totalCells);
        int32 row = this.rowArray[randomCell];
        int32 column = this.columnArray[randomCell];
        int32 x = point.getX() + (row * this.cellWidth);
        int32 y = point.getY() + (column * this.cellHeight);
        PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactory = DropLayerFactory.getInstance().getRandomInstance();
        AllBinaryTiledLayer tiledLayer = this.raceTrackGeographicMap.getAllBinaryTiledLayer();
        RaceTrackPickupLayer pickupLayer = ((RaceTrackPickupLayer)(Object)(PickupLayerCircularStaticPool.getInstance().getInstanceXYZ(pickedUpLayerInterfaceFactory, x, y, tiledLayer.getZP() + 3)));
        pickupLayer.setTiledLayer(tiledLayer);
        allBinaryLayerManager.append_(pickupLayer);
        }
    }
}

