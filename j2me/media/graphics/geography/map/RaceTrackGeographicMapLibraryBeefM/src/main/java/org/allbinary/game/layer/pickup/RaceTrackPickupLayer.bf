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

    public class RaceTrackPickupLayer : PickupLayer
    {
        public ViewPositionEventHandler viewPositionEventHandler;
        public const String NAME = "RaceTrackPickupLayer";

        public void jfields_RaceTrackPickupLayer()
        {
            this.viewPositionEventHandler = ViewPositionEventHandler.getInstance();
        }
    

        public this() : base(RaceTrackPickupLayer.NAME, RemoteInfo.REMOTE_INFO, 0, CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory.getFactoryInstance().getInstance(0), new Rectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0), new TileLayerPositionIntoViewPosition())
        {
            this.jfields_RaceTrackPickupLayer();
        
        }
    

        public virtual void setTiledLayer(AllBinaryTiledLayer tiledLayer)
        {
        TileLayerPositionIntoViewPosition viewPosition = ((TileLayerPositionIntoViewPosition)(Object)(this.getViewPosition()));
        viewPosition.setTiledLayer(tiledLayer);
        this.viewPositionEventHandler.addListener(((AllBinaryLayer)(Object)(this)));
        }
    

        public override void setDestroyed(bool destroyed)
        {
        base.setDestroyed(destroyed);
        if (this.isDestroyed())
        {
            this.viewPositionEventHandler.removeListener(this);
        }
        }
    }
}

