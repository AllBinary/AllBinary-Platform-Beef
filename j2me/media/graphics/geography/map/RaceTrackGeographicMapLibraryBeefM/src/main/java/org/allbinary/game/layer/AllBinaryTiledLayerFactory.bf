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

    public class AllBinaryTiledLayerFactory : AllBinaryTiledLayerFactoryInterface
    {

        public this()
        {
        }
    

        public virtual AllBinaryTiledLayer getInstance(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData)
        {
        AllBinaryTiledLayer allbinaryTiledLayer = null;
        TiledLayer tiledLayer = new TiledLayerFactory().getInstance(raceTrackData);
        allbinaryTiledLayer = new AllBinaryJ2METiledLayer(raceTrackData.getId(), tiledLayer, raceTrackData.getMapArray(), BasicColorFactory.getInstance().RED.intValue());
        allbinaryTiledLayer.setCells(raceTrackData.getMapArray());
        return allbinaryTiledLayer;
        }
    

        public virtual AllBinaryTiledLayer getMiniInstance(RaceTrackData raceTrackData)
        {
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        TiledLayer tiledLayer = new TiledLayerFactory().getMiniInstance(raceTrackData);
        AllBinaryTiledLayer allbinaryTiledLayer = new AllBinaryJ2METiledLayer(smallIntegerSingletonFactory.getAt((raceTrackData.getId().intValue() + 100) + 1), tiledLayer, raceTrackData.getMapArray(), BasicColorFactory.getInstance().RED.intValue());
        allbinaryTiledLayer.setCells(raceTrackData.getMapArray());
        return allbinaryTiledLayer;
        }
    }
}

