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

    public class GeographicMapCellHistoryProgress : GeographicMapCellHistoryProgressBase
    {
        public int32[] totalVisitedArray;
        public GeographicMapCellHistory[] geographicMapCellHistoryArray;

        public void jfields_GeographicMapCellHistoryProgress()
        {
            this.totalVisitedArray = NullUtil.getInstance().NULL_INT_ARRAY;
            this.geographicMapCellHistoryArray = GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY;
        }
    

        public this(GeographicMapCellHistory[] geographicMapCellHistoryArray)
        {
            this.jfields_GeographicMapCellHistoryProgress();
        this.geographicMapCellHistoryArray = geographicMapCellHistoryArray;
        this.init();
        }
    

        public override void init()
        {
        this.totalVisitedArray = new int32[((int32)this.geographicMapCellHistoryArray.Count)];
        }
    

        public override bool isAnyProgress()
        {
        bool isProgressing = false;
        int32 size = ((int32)this.geographicMapCellHistoryArray.Count);
        int32 currentTotalVisited = 0;
        int32 totalVisited = 0;
        for (int32 index = 0; index < size; index++)
        {
            totalVisited = this.geographicMapCellHistoryArray[index].getTotalVisited();
            currentTotalVisited = this.totalVisitedArray[index];
            if (currentTotalVisited < totalVisited)
            {
                isProgressing = true;
                this.totalVisitedArray[index] = totalVisited;
            }
        }
        return isProgressing;
        }
    }
}

