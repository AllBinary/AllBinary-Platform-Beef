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

    public class DynamicRaceTracksPathPrinter : RaceTracksPathPrinter
    {
        public LogUtil logUtil;

        public this()
        {
            this.jfields_DynamicRaceTracksPathPrinter();
        }

        public void jfields_DynamicRaceTracksPathPrinter()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public virtual void printAllPaths(RaceTrackGeographicMapInterfaceFactoryInterface raceTrackGeographicMapInterfaceFactoryInterface, PathFindingInfo pathFindingInfo, int32 size)
        {
        {
            for (int32 index = 0; index < size; index++)
            {
                BasicGeographicMap geographicMapInterface = raceTrackGeographicMapInterfaceFactoryInterface.getTrackInstance(SmallIntegerSingletonFactory.getInstance().getAt(index));
                BasicArrayList list = PathGenerator.getInstance().createList(geographicMapInterface, RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance(), pathFindingInfo, 10);
                JSystem.out_.println(JR.cat("Track ", JR.str(index)));
                this.printPaths(list);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.PROCESS, e);
        }
        }
    }
}

