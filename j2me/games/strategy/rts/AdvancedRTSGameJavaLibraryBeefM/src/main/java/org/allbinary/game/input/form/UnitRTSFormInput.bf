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

    public class UnitRTSFormInput : RTSFormInput
    {
        public GameNotificationEvent noMoneyGameNotificationEvent;
        public GameNotificationEvent newUnitGameNotificationEvent;
        public static Object DECAL_ID;

        static this()
        {
            UnitRTSFormInput.DECAL_ID = SmallIntegerSingletonFactory.getInstance().getAt(23);
        }
    

        public this(Group[] groupInterface) : base(groupInterface)
        {
        
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.noMoneyGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.newUnitGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NEW_UNIT, smallIntegerSingletonFactory.getAt(2), basicColorFactory.WHITE, BooleanFactory.getInstance().FALSE);
        this.getHashtable().put(WorkWaypoint.ID, smallIntegerSingletonFactory.getAt(50));
        }
    

        public override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        base.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(allBinaryGameLayerManager));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.newUnitGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        }
    

        public override void processGameSpecific(CollidableDestroyableDamageableLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, ABCustomItem item, int32 itemIndex)
        {
        base.process(layerManager);
        RTSLayer associatedRtsLayer2 = ((RTSLayer)(Object)(associatedRtsLayer));
        GeographicMapCellPositionAreaBase geographicMapCellPositionArea = associatedRtsLayer2.geographicMapCellPositionAreaBase;
        GeographicMapCellPosition geographicMapCellPosition = geographicMapCellPositionArea.getNextSurroundingGeographicMapCellPosition();
        this.getHashtable().put(Layer.ID, associatedRtsLayer);
        this.getHashtable().put(UnitRTSFormInput.DECAL_ID, (((AdvancedRTSPlayerLayerInterface)(Object)(rtsPlayerLayerInterface))).getDecalBasicColor());
        if (this.newUnconstructedRTSLayerInterfaceArray[itemIndex] == CollidableDestroyableDamageableLayer.getNullInstance())
        {
            this.newUnconstructedRTSLayerInterfaceArray[itemIndex] = this.getInstance(layerManager, item, geographicMapCellPosition);
        }
        else
        {
            GPoint selectedCellPoint = geographicMapCellPosition.getPoint();
            RTSLayer positionedLayer = ((RTSLayer)(Object)(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]));
            positionedLayer.setPosition(selectedCellPoint.getX(), selectedCellPoint.getY(), positionedLayer.getZP());
            GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(positionedLayer.allBinaryGameLayerManagerP));
            BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            positionedLayer.geographicMapCellPositionAreaBase.update(geographicMapInterface);
        }
        GPoint cellPoint = geographicMapCellPosition.getMidPoint();
        RTSLayer rtsLayer = ((RTSLayer)(Object)(this.newUnconstructedRTSLayerInterfaceArray[itemIndex]));
        rtsLayer.setPosition(cellPoint.getX() - rtsLayer.getHalfWidth(), cellPoint.getY() - rtsLayer.getHalfHeight(), rtsLayer.getZP());
        this.attemptBuild(associatedRtsLayer2, rtsPlayerLayerInterface, layerManager, ((RTSLayer)(Object)(rtsLayer)), itemIndex);
        }
    

        public void attemptBuild(RTSLayer associatedRtsLayer, RTSPlayerLayerInterface rtsPlayerLayerInterface, AllBinaryLayerManager layerManager, RTSLayer layerInterface, int32 itemIndex)
        {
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
            rtsPlayerLayerInterface.add(BuildingSound.getInstance());
            capital.removeMoney(cost);
            AssignWaypointsUtil.getInstance().set(((UnitLayer)(Object)(layerInterface)), ((AdvancedRTSGameLayer)(Object)(associatedRtsLayer)));
            layerManager.appendAt(layerInterface, PlayersSingletonFactory.total);
            AdvancedRTSPlayerLayerInterface advancedRTSPlayerLayerInterface = ((AdvancedRTSPlayerLayerInterface)(Object)(rtsPlayerLayerInterface));
            AdvancedPlayerOwnedRTSLayers advancedPlayerOwnedRTSLayers = advancedRTSPlayerLayerInterface.getAdvancedPlayerOwnedRTSLayers();
            advancedPlayerOwnedRTSLayers.addUnit(layerInterface);
            if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
            {
                GameNotificationEventHandler.getInstance().fireEvent(this.newUnitGameNotificationEvent);
            }
        }
        else
        {
            rtsPlayerLayerInterface.add(ErrorSound.getInstance());
            if (!(rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
            {
                GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent);
            }
        }
        }
    }
}

