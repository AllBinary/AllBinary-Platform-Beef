// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class WaypointRTSFormInput : RTSFormInput
    {
        public RTSLayerEvent WAYPOINT_EVENT;
        public GameNotificationEvent dragToSpotGameNotificationEvent;
        public GameNotificationEvent spotTakenGameNotificationEvent;
        public GameNotificationEvent buildingCollisionGameNotificationEvent;
        public GameNotificationEvent roadCollisionGameNotificationEvent;
        public GameNotificationEvent newWaypointGameNotificationEvent;
        public GameNotificationEvent noMoneyGameNotificationEvent;
        public bool isPrimaryWaypointCreator;
        public PathFindingLayerInterface stickyAssociatedRtsLayer;

        public void jfields_WaypointRTSFormInput()
        {
            this.WAYPOINT_EVENT = new RTSLayerEvent(NullRTSLayer.NULL_RTS_LAYER);
            this.stickyAssociatedRtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
        }
    

        public this(Group[] groupInterface, bool isPrimaryWaypointCreator) : base(groupInterface)
        {
            this.jfields_WaypointRTSFormInput();
        
        this.isPrimaryWaypointCreator = isPrimaryWaypointCreator;
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.dragToSpotGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().DRAG_TO_SPOT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.spotTakenGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().SPOT_TAKEN, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.buildingCollisionGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.roadCollisionGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().ROAD_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.newWaypointGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NEW_WAYPOINT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.noMoneyGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        }
    

        public override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        base.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(allBinaryGameLayerManager));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.dragToSpotGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.spotTakenGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.buildingCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.roadCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.newWaypointGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        }
    

        public override void processAtPoint(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GPoint point)
        {
        base.process(layerManager);
        if (this.isStickyItemSelected() || (JR.same(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance())))
        {
            if (this.isStickyItemSelected() && (JR.same(associatedRtsLayer, CollidableDestroyableDamageableLayer.getNullInstance())))
            {
                GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(layerManager));
                BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
                AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                int32 x = point.getX() + allBinaryTiledLayer.getXP();
                int32 y = point.getY() + allBinaryTiledLayer.getYP();
                GeographicMapCellPosition geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(x, y);
                this.processCellPosition(rtsPlayerLayerInterface, layerManager, geographicMapCellPosition);
            }
            else
            {
                if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
                {
                    GameNotificationEventHandler.getInstance().fireEvent(this.dragToSpotGameNotificationEvent);
                }
            }
        }
        else
        {
            if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
            {
                GameNotificationEventHandler.getInstance().fireEvent(this.spotTakenGameNotificationEvent);
            }
        }
        }
    

        public void processCellPosition(RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, GeographicMapCellPosition geographicMapCellPosition)
        {
        int32 itemIndex = this.getSelectedStickyItemIndex();
        if (this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == CollidableDestroyableDamageableLayer.getNullInstance())
        {
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, this.getSelectedStickyItem(), geographicMapCellPosition);
        }
        else
        {
            GPoint cellPoint = geographicMapCellPosition.getPoint();
            RTSLayer rtsLayer = ((RTSLayer)(Object)(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]));
            rtsLayer.setPosition(cellPoint.getX(), cellPoint.getY(), rtsLayer.getZP());
            GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(rtsLayer.allBinaryGameLayerManagerP));
            BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            rtsLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        }
        this.attemptBuild(rtsPlayerLayerInterface, layerManager, ((RTSLayer)(Object)(this.newUnconstructedRTSLayerInterfaceArray[itemIndex])), itemIndex);
        }
    

        public override void processStickyGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int32 index)
        {
        this.logUtil.putF(JR.cat("Set Sticking Item: ", JR.str(item)), this, "processSticky");
        this.setSelectedStickyItem(item);
        this.setSelectedStickyItemIndex(index);
        this.setStickyItemSelected(true);
        this.stickyAssociatedRtsLayer = ((RTSLayer)(Object)(associatedRtsLayer));
        this.getHashtable().put(Layer.ID, associatedRtsLayer);
        }
    

        public virtual bool attemptBuild(RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface, int32 itemIndex)
        {
        this.logUtil.putF(JR.cat("Layer: ", JR.str(layerInterface)), this, "attemptBuild");
        if (layerInterface == null)
        {
            this.logUtil.put("Layer was null", this, "attemptBuild", new JException());
            return false;
        }
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        BasicArrayList list = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        if (DropCellPositionHistory.getInstance().anyCellPositionWithDrop(list) || WaypointCellPositionHistory.getInstance().anyCellPositionWithDrop(list))
        {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
            {
                GameNotificationEventHandler.getInstance().fireEvent(this.buildingCollisionGameNotificationEvent);
            }
            return false;
        }
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(layerManager));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = ((RaceTrackGeographicMapCellTypeFactory)(Object)(geographicMapInterface.getGeographicMapCellTypeFactory()));
        GeographicMapCellType geographicMapCellType = null;
        for (int32 index = list.size(); (--index) >= 0; )
        {
            geographicMapCellType = geographicMapInterface.getCellTypeAt(((GeographicMapCellPosition)(Object)(list.get(index))));
            if (raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType))
            {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
                {
                    GameNotificationEventHandler.getInstance().fireEvent(this.roadCollisionGameNotificationEvent);
                }
                return false;
            }
        }
        int32 cost = layerInterface.getCost();
        Capital capital = rtsPlayerLayerInterface.getCapital();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Trying to Build: ");
        stringBuffer.append_(layerInterface.getName());
        stringBuffer.append_(" for: $");
        stringBuffer.appendint(cost);
        stringBuffer.append_(" with ");
        stringBuffer.appendint(capital.getTotalMoney());
        this.logUtil.putF(JR.toString(stringBuffer), this, "attemptBuild");
        if (cost <= capital.getTotalMoney())
        {
            layerInterface.construct(rtsPlayerLayerInterface);
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = CollidableDestroyableDamageableLayer.getNullInstance();
            capital.removeMoney(cost);
            WaypointCellPositionHistory.getInstance().addList(list, layerInterface);
            GeographicMapCellPosition geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layerInterface.getXP(), layerInterface.getYP());
            WaypointLayer waypointLayer = ((WaypointLayer)(Object)(layerInterface));
            this.addWayPoint(waypointLayer);
            RTSPlayerGameInput rtsPlayerGameInput = ((RTSPlayerGameInput)(Object)(rtsPlayerLayerInterface.getPlayerGameInput()));
            rtsPlayerGameInput.setSelectedRTSLayer(layerInterface, geographicMapCellPosition);
            AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = ((AdvancedRTSPlayerLayerInterface)(Object)(rtsPlayerLayerInterface));
            advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers().addWaypoint(layerInterface);
            layerManager.append_(layerInterface);
            AdvancedRTSGameLayer waypointAvancedRTSGameLayer = ((AdvancedRTSGameLayer)(Object)(waypointLayer));
            rtsPlayerLayerInterface.add(waypointAvancedRTSGameLayer.getWaypointBehavior().getWaypoint().getSound());
            if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
            {
                GameNotificationEventHandler.getInstance().fireEvent(this.newWaypointGameNotificationEvent);
            }
            return true;
        }
        else
        {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
            {
                GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent);
            }
            return false;
        }
        }
    

        public void addWayPoint(WaypointLayer layerInterface)
        {
        AdvancedRTSGameLayer stickyAssociatedAdvandedRtsLayer = ((AdvancedRTSGameLayer)(Object)(this.stickyAssociatedRtsLayer));
        BasicArrayList list = stickyAssociatedAdvandedRtsLayer.getWaypointBehavior().getOwnedWaypointList();
        RTSLayerUtil.getInstance().destroyAndClear(list);
        list.add(layerInterface);
        if (this.isPrimaryWaypointCreator)
        {
            PrimaryWaypointHelper.getInstance().setWaypointLayer(layerInterface);
        }
        this.WAYPOINT_EVENT.setRtsLayer(layerInterface);
        WaypointEventHandlerFactory.getInstance(layerInterface.getGroupInterface()[0]).fireEvent(this.WAYPOINT_EVENT);
        }
    }
}

