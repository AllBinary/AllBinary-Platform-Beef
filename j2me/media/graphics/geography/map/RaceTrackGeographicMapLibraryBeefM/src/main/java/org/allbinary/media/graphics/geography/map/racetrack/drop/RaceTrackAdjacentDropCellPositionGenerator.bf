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

    public class RaceTrackAdjacentDropCellPositionGenerator : RaceTrackDropCellPositionGenerator
    {
        public LayerCoveringCellPositionsUtil layerCoveringCellPositionsUtil;
        public GroupCommonFactory groupCommonFactory;
        public GeographicMapCellPosition[] surroundingCellPositions;
        public ABHashtable hashtable;
        public GeographicMapDirectionUtil geographicMapDirectionUtil;
        public static RaceTrackAdjacentDropCellPositionGenerator SINGLETON;

        static this()
        {
            RaceTrackAdjacentDropCellPositionGenerator.SINGLETON = new RaceTrackAdjacentDropCellPositionGenerator();
        }

        public void jfields_RaceTrackAdjacentDropCellPositionGenerator()
        {
            this.layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil.getInstance();
            this.groupCommonFactory = GroupCommonFactory.getInstance();
            this.surroundingCellPositions = new GeographicMapCellPosition[4];
            this.hashtable = StdUtil.getInstance().createHashtable();
            this.geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance();
        }
    

        public static DropCellPositionGeneratorInterface getInstance()
        {
        return RaceTrackAdjacentDropCellPositionGenerator.SINGLETON;
        }
    

        public this()
        {
            this.jfields_RaceTrackAdjacentDropCellPositionGenerator();
        }
    

        public GeographicMapCellPosition getFirstNonRoadAdjacentCellPosition(int32 column, int32 row)
        {
        GeographicMapCellPosition nonRoadGeographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = this.raceTrackGeographicMap.getGeographicMapCellPositionFactory();
        this.surroundingCellPositions[0] = geographicMapCellPositionFactory.getAt(column, row - 1);
        this.surroundingCellPositions[1] = geographicMapCellPositionFactory.getAt(column, row + 1);
        this.surroundingCellPositions[2] = geographicMapCellPositionFactory.getAt(column - 1, row);
        this.surroundingCellPositions[3] = geographicMapCellPositionFactory.getAt(column + 1, row);
        BaseRaceTrackGeographicMap baseRaceTrackGeographicMap = ((BaseRaceTrackGeographicMap)(Object)(this.raceTrackGeographicMap));
        RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = ((RaceTrackGeographicMapCellTypeFactory)(Object)(baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory()));
        GeographicMapCellPosition geographicMapCellPosition = null;
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType = null;
        for (int32 index = ((int32)this.surroundingCellPositions.Count); (--index) >= 0; )
        {
            geographicMapCellPosition = this.surroundingCellPositions[index];
            raceTrackGeographicMapCellType = ((RaceTrackGeographicMapCellType)(Object)(this.raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition)));
            if (!(raceTrackGeographicMapCellTypeFactory.isPath(raceTrackGeographicMapCellType)))
            {
                nonRoadGeographicMapCellPosition = geographicMapCellPosition;
                break;
            }
        }
        return nonRoadGeographicMapCellPosition;
        }
    

        public override void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
        {
        this.hashtable.put(AllBinaryGameLayerManager.ID, allBinaryGameLayerManager);
        base.update(allBinaryGameLayerManager, geographicMapInterface);
        }
    

        public override void drop(AllBinaryLayerManager allBinaryLayerManager, int32 index)
        {
        GeographicMapCellPosition geographicMapCellPosition = ((GeographicMapCellPosition)(Object)(this.list.get(index)));
        GeographicMapCellPosition randomGeographicMapCellPosition = this.getFirstNonRoadAdjacentCellPosition(geographicMapCellPosition.getColumn(), geographicMapCellPosition.getRow());
        if (randomGeographicMapCellPosition == null)
        {
            return;
        }
        DropCellPositionHistory dropCellPositionHistory = DropCellPositionHistory.getInstance();
        if (!(dropCellPositionHistory.isCellPositionWithDrop(geographicMapCellPosition)))
        {
            Direction direction = this.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition(randomGeographicMapCellPosition, geographicMapCellPosition);
            Object objectCanBeNull = this.hashtable.get(this.groupCommonFactory.ID);
            if (objectCanBeNull != null)
            {
            }
            else
            {
                this.hashtable.put(this.groupCommonFactory.ID, BasicGroupFactory.getInstance().NONE_ARRAY);
            }
            this.hashtable.put(DirectionFactory.getInstance().NAME, direction);
            GPoint point = randomGeographicMapCellPosition.getPoint();
            int32 x = point.getX();
            int32 y = point.getY();
            int32 z = point.getZ();
            AllBinaryLayer layerInterface = RaceTrackAdjacentDropLayerFactory.getInstance().getRandomInstance().getNextInstance(this.hashtable, x, y, z);
            BaseRaceTrackGeographicMap baseRaceTrackGeographicMap = ((BaseRaceTrackGeographicMap)(Object)(this.raceTrackGeographicMap));
            BasicArrayList list = this.layerCoveringCellPositionsUtil.getAll(baseRaceTrackGeographicMap, randomGeographicMapCellPosition, layerInterface, new BasicArrayListD());
            if (dropCellPositionHistory.anyCellPositionWithDrop(list))
            {
                return;
            }
            GeographicMapCellType geographicMapCellType = null;
            for (int32 index2 = list.size(); (--index2) >= 0; )
            {
                geographicMapCellType = this.raceTrackGeographicMap.getCellTypeAt(((GeographicMapCellPosition)(Object)(list.get(index2))));
                if (this.raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType))
                {
                    return;
                }
            }
            dropCellPositionHistory.addAll(list, layerInterface);
            allBinaryLayerManager.append_(layerInterface);
        }
        }
    }
}

