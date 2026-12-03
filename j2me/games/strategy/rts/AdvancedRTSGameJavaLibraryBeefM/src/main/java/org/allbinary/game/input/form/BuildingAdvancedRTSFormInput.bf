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

    public class BuildingAdvancedRTSFormInput : BuildingRTSFormInput
    {
        public GameNotificationEvent atLeastOneHouseGameNotificationEvent;
        public RTSLayerEvent BUILD_BUILDING_RTS_LAYER_EVENT;

        public void jfields_BuildingAdvancedRTSFormInput()
        {
            this.BUILD_BUILDING_RTS_LAYER_EVENT = new RTSLayerEvent(NullPathFindingLayer.NULL_PATH_FINDING_LAYER);
        }
    

        public this(Group[] groupInterface, bool isUnitProducer) : base(groupInterface, isUnitProducer)
        {
            this.jfields_BuildingAdvancedRTSFormInput();
        
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.atLeastOneHouseGameNotificationEvent = new GameNotificationEvent(this, "Build At Least One House First", SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        }
    

        public override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        base.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(allBinaryGameLayerManager));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.atLeastOneHouseGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        }
    

        public override bool isPositionBlocked()
        {
        if (DropCellPositionHistory.getInstance().isCellPositionWithDrop(this.getSelectedGeographicCellPosition()) || WaypointCellPositionHistory.getInstance().isCellPositionWithDrop(this.getSelectedGeographicCellPosition()))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public override bool isBuildAttemptValid(RTSPlayerLayerInterface rtsPlayerLayerInterface, RTSLayer layerInterface)
        {
        AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = ((AdvancedRTSPlayerLayerInterface)(Object)(rtsPlayerLayerInterface));
        AdvancedPlayerOwnedRTSLayers advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers();
        int32 totalHouses = advancedPlayerOwnedRTSLayers.getHouseList().size();
        if ((totalHouses < 1) && (JString.indexOf(layerInterface.getName(), " House") < 0))
        {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
            {
                GameNotificationEventHandler.getInstance().fireEvent(this.atLeastOneHouseGameNotificationEvent);
            }
            return false;
        }
        return base.isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface);
        }
    

        public override void add(RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface)
        {
        this.BUILD_BUILDING_RTS_LAYER_EVENT.setRtsLayer(layerInterface);
        BuildingEventHandler.getInstance().fireEvent(this.BUILD_BUILDING_RTS_LAYER_EVENT);
        if ((((AdvancedRTSPlayerLayerInterface)(Object)(rtsPlayerLayerInterface))).isLocalPlayer())
        {
            LocalPlayerBuildingEventHandler.getInstance().fireEvent(this.BUILD_BUILDING_RTS_LAYER_EVENT);
        }
        base.add(rtsPlayerLayerInterface, layerManager, layerInterface);
        }
    }
}

