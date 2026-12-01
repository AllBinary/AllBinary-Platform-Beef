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

    public class AnyRandomDropCellPositionGenerator : BaseDropCellPositionGenerator
    {
        public BasicArrayList list;
        public Object geographicMapInterface;

        public this()
        {
            this.jfields_AnyRandomDropCellPositionGenerator();
        }

        public void jfields_AnyRandomDropCellPositionGenerator()
        {
            this.list = new BasicArrayListD();
            this.geographicMapInterface = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public override void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
        {
        this.geographicMapInterface = geographicMapInterface;
        BasicGeographicMapCellPositionFactory basicGeographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        MyRandomFactory randomFactory = MyRandomFactory.getInstance();
        AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int32 total = tiledLayer.getColumns() * tiledLayer.getRows();
        int32 randomColumn = 0;
        int32 randomRow = 0;
        GeographicMapCellPosition geographicMapCellPosition = null;
        for (int32 index = total; (--index) >= 0; )
        {
            randomColumn = randomFactory.getAbsoluteNextInt(tiledLayer.getColumns());
            randomRow = randomFactory.getAbsoluteNextInt(tiledLayer.getRows());
            geographicMapCellPosition = basicGeographicMapCellPositionFactory.getAt(randomColumn, randomRow);
            if (this.isDropAllowedAt(geographicMapCellPosition))
            {
                this.list.add(geographicMapCellPosition);
            }
        }
        }
    

        public override void processTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        }
    }
}

