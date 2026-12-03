// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class BuildingRTSFormInput : RTSFormInput
    {
        public bool isUnitProducer;
        public GameNotificationEvent buildOnPathGameNotificationEvent;
        public GameNotificationEvent spotTakenGameNotificationEvent;
        public GameNotificationEvent selectBuildSpotGameNotificationEvent;
        public GameNotificationEvent roadCollisionGameNotificationEvent;
        public GameNotificationEvent noMoneyGameNotificationEvent;
        public GameNotificationEvent buildingCollisionGameNotificationEvent;
        public GameNotificationEvent structureToCloseCollisionGameNotificationEvent;
        public GameNotificationEvent buildingGameNotificationEvent;
        public GameNotificationEvent mapEdgeGameNotificationEvent;
        public DropCellPositionHistory dropCellPositionHistory;

        public void jfields_BuildingRTSFormInput()
        {
            this.dropCellPositionHistory = DropCellPositionHistory.getInstance();
        }
    

        public this(Group[] groupInterface, bool isUnitProducer) : base(groupInterface)
        {
            this.jfields_BuildingRTSFormInput();
        
        this.isUnitProducer = isUnitProducer;
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.buildOnPathGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().BUILD_ON_PATH, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.spotTakenGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().SPOT_TAKEN, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.selectBuildSpotGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().SELECT_BUILD_SPOT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.roadCollisionGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().ROAD_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.noMoneyGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.buildingCollisionGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().BUILDING_COLLISION, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.structureToCloseCollisionGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().STRUCTURE_TO_CLOSE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.buildingGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().BUILDING, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.mapEdgeGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().MAP_EDGE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        }
    

        public override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        base.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(allBinaryGameLayerManager));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.buildOnPathGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.spotTakenGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.selectBuildSpotGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.roadCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.buildingCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.structureToCloseCollisionGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.buildingGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.mapEdgeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        }
    

        public override void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int32 itemIndex)
        {
        base.process(layerManager);
        this.buildFromMotionInput(rtsPlayerLayerInterface, layerManager, item, itemIndex);
        }
    

        public virtual bool isPositionBlocked()
        {
        return this.dropCellPositionHistory.isCellPositionWithDrop(this.getSelectedGeographicCellPosition());
        }
    

        public bool isDemoLocked(ABCustomItem item)
        {
        LayerInterfaceFactoryImageItem factoryItem = ((LayerInterfaceFactoryImageItem)(Object)(item));
        DemoLockedWithCostLayerInterfaceFactoryInterface layerInterfaceFactoryInterface = ((DemoLockedWithCostLayerInterfaceFactoryInterface)(Object)(factoryItem.getLayerInterfaceFactoryInterface()));
        if (LockedUtil.getInstance().isLocked() && layerInterfaceFactoryInterface.isDemoLocked())
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void buildFromMotionInput(RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int32 itemIndex)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(commonStrings.START, this, "buildFromMotionInput");
        if (layerManager == null)
        {
            { JR.Throw(new JRuntimeException()); return; }
        }
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(layerManager));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        if (this.isDemoLocked(item))
        {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            LockedFeatureNotificationUtil.getInstance().fireWithColor(geographicMapInterface.getForegroundBasicColor());
            return;
        }
        GeographicMapCellPosition geographicMapCellPosition = this.getSelectedGeographicCellPosition();
        if (!JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        {
            if (!(this.isPositionBlocked()))
            {
                GeographicMapCellType geographicMapCellType = geographicMapInterface.getCellTypeAt(geographicMapCellPosition);
                RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = ((RaceTrackGeographicMapCellTypeFactory)(Object)(geographicMapInterface.getGeographicMapCellTypeFactory()));
                if (!(raceTrackGeographicMapCellTypeFactory.isPath(geographicMapCellType)))
                {
                    if (this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == CollidableDestroyableDamageableLayer.getNullInstance())
                    {
                        this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, item, geographicMapCellPosition);
                    }
                    else
                    {
                        RTSLayer positionedLayer = ((RTSLayer)(Object)(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]));
                        GPoint cellPoint = geographicMapCellPosition.getPoint();
                        positionedLayer.setPosition(cellPoint.getX(), cellPoint.getY(), cellPoint.getZ());
                        positionedLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface);
                    }
                    RTSLayer rtsLayer = ((RTSLayer)(Object)(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]));
                    this.attemptBuild(rtsPlayerLayerInterface, layerManager, rtsLayer, itemIndex);
                }
                else
                {
                    rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                    if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
                    {
                        GameNotificationEventHandler.getInstance().fireEvent(this.buildOnPathGameNotificationEvent);
                    }
                }
            }
            else
            {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
                {
                    GameNotificationEventHandler.getInstance().fireEvent(this.spotTakenGameNotificationEvent);
                }
            }
        }
        else
        {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
            {
                GameNotificationEventHandler.getInstance().fireEvent(this.selectBuildSpotGameNotificationEvent);
            }
        }
        }
    

        public virtual bool attemptBuild(RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface, int32 itemIndex)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_("Layer: ").append_(StringUtil.getInstance().toString(layerInterface))), this, "attemptBuild");
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        BasicArrayList occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        if (!(this.isBuildAttemptValid(rtsPlayerLayerInterface, layerInterface)))
        {
            return false;
        }
        GeographicMapCellType geographicMapCellType = null;
        for (int32 index = occupyList.size() - 1; index >= 0; index--)
        {
            GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(layerManager));
            BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            geographicMapCellType = geographicMapInterface.getCellTypeAt(((GeographicMapCellPosition)(Object)(occupyList.get(index))));
            RaceTrackGeographicMapCellTypeFactory raceTrackGeographicMapCellTypeFactory = ((RaceTrackGeographicMapCellTypeFactory)(Object)(geographicMapInterface.getGeographicMapCellTypeFactory()));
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
            this.add(rtsPlayerLayerInterface, layerManager, layerInterface);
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
    

        public virtual bool isBuildAttemptValid(RTSPlayerLayerInterface rtsPlayerLayerInterface, RTSLayer layerInterface)
        {
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        BasicArrayList occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        if (this.dropCellPositionHistory.anyCellPositionWithDrop(occupyList))
        {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
            {
                GameNotificationEventHandler.getInstance().fireEvent(this.buildingCollisionGameNotificationEvent);
            }
            return false;
        }
        if (this.isUnitProducer && this.dropCellPositionHistory.anyCellPositionWithDrop(geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList()))
        {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
            {
                GameNotificationEventHandler.getInstance().fireEvent(this.structureToCloseCollisionGameNotificationEvent);
            }
            return false;
        }
        else
        {
            if (this.isSurroundingCellsOffMap(layerInterface))
            {
                rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
                {
                    GameNotificationEventHandler.getInstance().fireEvent(this.mapEdgeGameNotificationEvent);
                }
                return false;
            }
        }
        return true;
        }
    

        public virtual void add(RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface)
        {
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        BasicArrayList occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        this.dropCellPositionHistory.addAll(occupyList, layerInterface);
        RTSPlayerGameInput rtsPlayerGameInput = ((RTSPlayerGameInput)(Object)(rtsPlayerLayerInterface.getPlayerGameInput()));
        rtsPlayerGameInput.setSelectedRTSLayer(layerInterface, this.getSelectedGeographicCellPosition());
        layerManager.append_(layerInterface);
        rtsPlayerLayerInterface.add(BuildingSound.getInstance());
        if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
        {
            GameNotificationEventHandler.getInstance().fireEvent(this.buildingGameNotificationEvent);
        }
        }
    

        public bool isSurroundingCellsOffMap(RTSLayer layerInterface)
        {
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea = layerInterface.geographicMapCellPositionAreaBase;
        BasicArrayList occupyList = geographicMapCellPositionArea.getOccupyingGeographicMapCellPositionList();
        BasicArrayList surroundList = geographicMapCellPositionArea.getSurroundingGeographicMapCellPositionList();
        int32 occupySize = occupyList.size();
        int32 surroundSize = surroundList.size();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("occupySize: ");
        stringBuffer.appendint(occupySize);
        stringBuffer.append_(" surroundSize: ");
        stringBuffer.appendint(surroundSize);
        stringBuffer.append_(" surroundList: ");
        stringBuffer.append_(StringUtil.getInstance().toString(surroundList));
        this.logUtil.putF(JR.toString(stringBuffer), this, "isSurroundingCellsOffMap");
        bool isSurroundOffMap = false;
        if ((occupySize == 1) && (surroundSize != 8))
        {
            isSurroundOffMap = true;
        }
        else if ((occupySize == 4) && (surroundSize != 12))
        {
            isSurroundOffMap = true;
        }
        if ((occupySize == 0) || isSurroundOffMap)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    }
}

