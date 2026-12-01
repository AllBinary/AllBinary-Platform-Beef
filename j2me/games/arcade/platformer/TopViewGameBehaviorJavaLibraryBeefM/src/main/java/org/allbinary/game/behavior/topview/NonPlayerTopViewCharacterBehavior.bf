// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class NonPlayerTopViewCharacterBehavior : TopViewCharacterBehavior
    {
        public MultiGeographicMapBehavior geographicMapBehavior;
        public BasicTerrainInfo CLIFF;

        public this()
        {
            this.jfields_NonPlayerTopViewCharacterBehavior();
        }

        public void jfields_NonPlayerTopViewCharacterBehavior()
        {
            this.geographicMapBehavior = new MultiGeographicMapBehavior();
            this.CLIFF = new BasicTerrainInfo(AngleFactory.getInstance().DOWN);
        }
    

        public virtual void terrainEvent(AllBinaryLayer layer, Direction direction, int32 x, int32 y, BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellType[] geographicMapCellTypeArray, GeographicMapCellPosition geographicMapCellPosition)
        {
        int32 maxColumns = geographicMapInterfaceArray[0].getAllBinaryTiledLayer().getColumns();
        if ((geographicMapCellPosition.getColumn() > 0) && (geographicMapCellPosition.getColumn() < maxColumns))
        {
            GeographicMapCellPosition nextTerrainGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
            BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterfaceArray[0].getGeographicMapCellPositionFactory();
            if (JR.same(direction, DirectionFactory.getInstance().LEFT))
            {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(geographicMapCellPosition.getColumn() - 1, geographicMapCellPosition.getRow());
            }
            else if (JR.same(direction, DirectionFactory.getInstance().RIGHT))
            {
                nextTerrainGeographicMapCellPosition = geographicMapCellPositionFactory.getAt(geographicMapCellPosition.getColumn() + 1, geographicMapCellPosition.getRow());
            }
            this.geographicMapBehavior.getCellTypeAt(geographicMapInterfaceArray, geographicMapCellTypeArray, nextTerrainGeographicMapCellPosition);
            bool hasSolidBlock = this.hasSolidBlock(geographicMapInterfaceArray, geographicMapCellTypeArray);
            if (!(hasSolidBlock))
            {
                TerrainEvent terrainEvent = TerrainEventCircularStaticPool.getInstance().getNext(this.CLIFF);
                TerrainEventHandler.getInstance(layer).fireEvent(terrainEvent);
            }
        }
        }
    

        public override void terrainMove(AllBinaryLayer layer, BasicGeographicMap[] geographicMapInterfaceArray, int32 x, int32 y)
        {
        layer.moveDXY(x, y);
        }
    }
}

