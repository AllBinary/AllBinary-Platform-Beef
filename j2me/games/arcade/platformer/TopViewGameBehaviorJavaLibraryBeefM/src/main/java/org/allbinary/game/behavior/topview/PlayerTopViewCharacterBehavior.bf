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

    public class PlayerTopViewCharacterBehavior : TopViewCharacterBehavior
    {
        public LogUtil logUtil;

        public this()
        {
            this.jfields_PlayerTopViewCharacterBehavior();
        }

        public void jfields_PlayerTopViewCharacterBehavior()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public override void terrainEvent(AllBinaryLayer layer, Direction direction, int32 x, int32 y, BasicGeographicMap[] geographicMapInterfaceArray, GeographicMapCellPosition geographicMapCellPosition)
        {
        TrackingEventHandler.getInstance().fireEvent(TrackingEventCircularStaticPool.getInstance().getNextInstance(layer));
        }
    

        public override void terrainMove(AllBinaryLayer layer, BasicGeographicMap[] geographicMapInterfaceArray, int32 x, int32 y)
        {
        BasicGeographicMapUtil basicGeographicMapUtil = BasicGeographicMapUtil.getInstance();
        basicGeographicMapUtil.setPosition(geographicMapInterfaceArray, x, y);
        }
    

        public void moveIfOnScreen(AllBinaryLayer layer, int32 ax, int32 ay)
        {
        }
    

        public bool isTiledLayerMoveable(AllBinaryTiledLayer terrainTiledLayer, int32 x, int32 y)
        {
        return (((terrainTiledLayer.getXP() + DisplayInfoSingleton.getInstance().getLastWidth()) < terrainTiledLayer.getWidth()) || (x < 0)) && ((terrainTiledLayer.getXP() > 0) || (x > 0));
        }
    }
}

