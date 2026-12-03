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

    public class RaceTrackDropCellPositionGenerator : BaseDropCellPositionGenerator
    {
        public BasicArrayList list;
        public TimeDelayHelper timeDelayHelper;
        public int32 STRAIGHTAWAY;
        public RaceTrackGeographicMapInterface raceTrackGeographicMap;
        public GeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory;
        public BasicArrayListUtil basicArrayListUtil;

        public void jfields_RaceTrackDropCellPositionGenerator()
        {
            this.list = new BasicArrayListD();
            this.STRAIGHTAWAY = 4;
            this.raceTrackGeographicMap = NullRaceTrackGeographicMap.NULL_RACE_TRACK_GEOGRAPHIC_MAP;
            this.raceTrackGeographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_RaceTrackDropCellPositionGenerator();
        this.timeDelayHelper = new TimeDelayHelper(10000);
        }
    

        public void init()
        {
        this.list.clear();
        }
    

        public override bool isDropAllowedAt(GeographicMapCellPosition geographicMapCellPosition)
        {
        RaceTrackGeographicMapCellType raceTrackGeographicMapCellType = ((RaceTrackGeographicMapCellType)(Object)(this.raceTrackGeographicMap.getCellTypeAt(geographicMapCellPosition)));
        RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = ((RaceTrackGeographicMapCellTypeFactory)(Object)(this.raceTrackGeographicMapCellTypeFactory));
        if ((JR.same(raceTrackGeographicMapCellType, raceTrackGeographicMapCellTypeFactory.HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE)) || (JR.same(raceTrackGeographicMapCellType, raceTrackGeographicMapCellTypeFactory.VERTICAL_STRAIGHT_ROAD_CELL_TYPE)))
        {
            return true;
        }
        return false;
        }
    

        public override void update(AllBinaryGameLayerManager allBinaryGameLayerManager, BasicGeographicMap geographicMapInterface)
        {
        this.init();
        BaseRaceTrackGeographicMap baseRaceTrackGeographicMap = ((BaseRaceTrackGeographicMap)(Object)(geographicMapInterface));
        this.raceTrackGeographicMap = baseRaceTrackGeographicMap;
        this.raceTrackGeographicMapCellTypeFactory = ((RaceTrackGeographicMapCellTypeFactory)(Object)(baseRaceTrackGeographicMap.getGeographicMapCellTypeFactory()));
        GeographicMapCellHistory roadGeographicMapCellHistory = RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance();
        BasicArrayList trackedList = roadGeographicMapCellHistory.getTracked();
        GeographicMapCellPosition geographicMapCellPosition = null;
        int32 lastIndex = trackedList.size() - 1;
        int32 total = 0;
        int32 ahead = 0;
        for (int32 index = lastIndex; index > 0; index--)
        {
            geographicMapCellPosition = ((GeographicMapCellPosition)(Object)(trackedList.get(index)));
            total = 0;
            ahead = index;
            while (this.isDropAllowedAt(((GeographicMapCellPosition)(Object)(trackedList.get(ahead)))))
            {
                total++;
                if (total > this.STRAIGHTAWAY)
                {
                    this.list.add(geographicMapCellPosition);
                    break;
                }
                ahead++;
                if (ahead > lastIndex)
                {
                    break;
                }
            }
        }
        int32 size = this.list.size();
        for (int32 index = size - 1; index >= 0; index--)
        {
            this.drop(allBinaryGameLayerManager, index);
        }
        }
    

        public override void processTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        if (this.timeDelayHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime))
        {
            int32 index = this.basicArrayListUtil.getRandomIndex(this.list);
            this.drop(allBinaryLayerManager, index);
        }
        }
    

        public virtual void drop(AllBinaryLayerManager allBinaryLayerManager, int32 index)
        {
        { JR.Throw(new JException(CommonStrings.getInstance().NOT_IMPLEMENTED)); return; }
        }
    }
}

