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

    public class AllBinaryThreedTiledLayerFactory
    {
        public static AllBinaryThreedTiledLayerFactory instance;

        static this()
        {
            AllBinaryThreedTiledLayerFactory.instance = new AllBinaryThreedTiledLayerFactory();
        }

        public this()
        {
        }
    

        public static AllBinaryThreedTiledLayerFactory getInstance()
        {
        return AllBinaryThreedTiledLayerFactory.instance;
        }
    

        public virtual AllBinaryTiledLayer getInstance(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData)
        {
        { JR.Throw(new JException("No Threed")); return default; }
        }
    }
}

