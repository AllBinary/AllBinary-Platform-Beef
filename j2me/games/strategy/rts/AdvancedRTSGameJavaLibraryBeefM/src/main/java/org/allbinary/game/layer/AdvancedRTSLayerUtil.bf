// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot  
namespace AllBinary
{

    public class AdvancedRTSLayerUtil
    {
        public static AdvancedRTSLayerUtil instance;

        static this()
        {
            AdvancedRTSLayerUtil.instance = new AdvancedRTSLayerUtil();
        }

        public this()
        {
        }
    

        public static AdvancedRTSLayerUtil getInstance()
        {
        return AdvancedRTSLayerUtil.instance;
        }
    

        public ABHashtable createFakeRTSLayerHashtable(BaseRaceTrackGeographicMap baseRaceTrackGeographicMap)
        {
        ABHashtable hashtable = RTSLayerUtil.getInstance().createFakeRTSLayerHashtable(baseRaceTrackGeographicMap);
        hashtable.put(WorkWaypoint.ID, SmallIntegerSingletonFactory.getInstance().getAt(50));
        return hashtable;
        }
    }
}

