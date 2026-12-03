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

    public class SelectedRTSLayersPlayerGameInput : PlayerGameInput
    {
        public GameInputProcessor[] inputProcessorArray;
        public BasicArrayList list;
        public bool isSingleKeyProcessing;
        public BasicArrayList selectedRTSLayersList;
        public BasicArrayList preSelectedRTSLayersList;
        public BasicArrayList paintSelectedRTSLayersList;
        public RTSPlayerLayerInterface rtsPlayerLayerInterface;
        public Visitor selectRTSLayerVisitorInterface;
        public GameNotificationEvent upgradeGameNotificationEvent;
        public GameNotificationEvent noMoneyGameNotificationEvent;
        public GameNotificationEvent downgradeGameNotificationEvent;

        public void jfields_SelectedRTSLayersPlayerGameInput()
        {
            this.inputProcessorArray = new GameInputProcessor[InputFactory.getInstance().MAX];
            this.isSingleKeyProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) || Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS);
            this.selectedRTSLayersList = new BasicArrayListD();
            this.preSelectedRTSLayersList = new BasicArrayListD();
            this.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance();
        }
    

        public this(RTSLayerInfoPaintable towerInfoPaintable, RTSPlayerLayerInterface rtsPlayerLayerInterface, BasicArrayList list, int32 playerInputId, SelectRTSLayerVisitorFactoryInterface selectRTSLayerVisitorFactoryInterface) : base(list, new BasicArrayListD(), playerInputId)
        {
            this.jfields_SelectedRTSLayersPlayerGameInput();
        
        this.initInputProcessors();
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface;
        this.list = list;
        this.selectRTSLayerVisitorInterface = selectRTSLayerVisitorFactoryInterface.create(this);
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.upgradeGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().UPGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.noMoneyGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NO_MONEY, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        this.downgradeGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().DOWNGRADE, smallIntegerSingletonFactory.getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        }
    

        public virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(allBinaryGameLayerManager));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.upgradeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.noMoneyGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        this.downgradeGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        }
    

        public virtual bool isSelected(RTSLayer rtsLayer)
        {
        if (this.selectedRTSLayersList.contains(rtsLayer))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void upgrade()
        {
        bool anyChanged = false;
        for (int32 index = this.selectedRTSLayersList.size() - 1; index >= 0; index--)
        {
            RTSLayer rtsLayer = ((RTSLayer)(Object)(this.selectedRTSLayersList.get(index)));
            if (rtsLayer.isUpgradeable())
            {
                Capital capital = this.rtsPlayerLayerInterface.getCapital();
                int32 upgradeCost = rtsLayer.getUpgradeCost();
                if (upgradeCost <= capital.getTotalMoney())
                {
                    anyChanged = true;
                    this.rtsPlayerLayerInterface.add(UpgradeSound.getInstance());
                    rtsLayer.upgrade();
                    capital.removeMoney(upgradeCost);
                    if (!(this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
                    {
                        GameNotificationEventHandler.getInstance().fireEvent(this.upgradeGameNotificationEvent);
                    }
                }
                else
                {
                    this.rtsPlayerLayerInterface.add(ErrorSound.getInstance());
                    if (!(this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
                    {
                        GameNotificationEventHandler.getInstance().fireEvent(this.noMoneyGameNotificationEvent);
                    }
                }
            }
        }
        if (anyChanged)
        {
            RTSPlayerGameInput rtsPlayerGameInput = (((RTSPlayerGameInput)(Object)(this.rtsPlayerLayerInterface.getPlayerGameInput())));
            rtsPlayerGameInput.updatePaintable();
        }
        }
    

        public virtual void downgrade()
        {
        bool anyChanged = false;
        for (int32 index = this.selectedRTSLayersList.size(); (--index) >= 0; )
        {
            RTSLayer rtsLayer = ((RTSLayer)(Object)(this.selectedRTSLayersList.get(index)));
            if (rtsLayer.isDowngradeable())
            {
                anyChanged = true;
                this.rtsPlayerLayerInterface.add(DowngradeSound.getInstance());
                int32 downgradeCost = rtsLayer.getDowngradeCost();
                rtsLayer.downgrade();
                Capital capital = this.rtsPlayerLayerInterface.getCapital();
                capital.addMoney(downgradeCost);
                if (!(this.rtsPlayerLayerInterface.implmentsArtificialIntelligenceCompositeInterface()))
                {
                    GameNotificationEventHandler.getInstance().fireEvent(this.downgradeGameNotificationEvent);
                }
            }
        }
        if (anyChanged)
        {
            RTSPlayerGameInput rtsPlayerGameInput = (((RTSPlayerGameInput)(Object)(this.rtsPlayerLayerInterface.getPlayerGameInput())));
            rtsPlayerGameInput.updatePaintable();
        }
        }
    

        public virtual void initInputProcessors()
        {
        this.inputProcessorArray[Canvas.KEY_NUM1] = new SelectedRTSLayersPlayerUpgradeGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM3] = new SelectedRTSLayersPlayerDowngradeGameInputProcessor(this);
        GameInputProcessorUtil.init(this.inputProcessorArray);
        }
    

        public virtual void processInputKey(int32 key)
        {
        if (this.selectedRTSLayersList != null)
        {
            this.inputProcessorArray[key].processEvent(AllBinaryGameLayerManager.getNullInstance(), GameKeyEvent.NONE);
        }
        }
    

        public virtual void processInput(AllBinaryLayerManager layerManager)
        {
        {
            int32 size = this.list.size();
            int32 key = 0;
            for (int32 index = 0; index < size; index++)
            {
                GameKeyEvent gameKeyEvent = ((GameKeyEvent)(Object)(this.list.get(index)));
                key = gameKeyEvent.getKey();
                this.processInputKey(key);
            }
            if (this.isSingleKeyProcessing)
            {
                this.clear();
            }
            else
            {
                this.update();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.gameInputStrings.PROCESS_INPUT, e);
        }
        }
    

        public virtual BasicArrayList getSelectedBasicArrayList()
        {
        return this.selectedRTSLayersList;
        }
    

        public virtual void addSelectedRTSLayer(RTSLayer selectedLayer)
        {
        this.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance();
        if (JR.same(selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance()))
        {
            this.deselectAll();
            this.selectedRTSLayersList.clear();
        }
        else
        {
            if (!(this.selectedRTSLayersList.contains(selectedLayer)))
            {
                this.selectedRTSLayersList.add(selectedLayer);
            }
        }
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList;
        }
    

        public virtual void setSelectedRTSLayer(CollidableDestroyableDamageableLayer selectedLayer)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Selected Layer: ");
        if (selectedLayer != null)
        {
            stringBuffer.append_(selectedLayer.getName());
        }
        this.logUtil.putF(JR.toString(stringBuffer), this, "setSelectedRTSLayer");
        this.paintSelectedRTSLayersList = BasicArrayListUtil.getInstance().getImmutableInstance();
        this.selectRTSLayerVisitorInterface.visit(selectedLayer);
        this.deselectAll();
        if (this.selectedRTSLayersList.size() > 0)
        {
            this.getPreSelectedRTSLayersList().clear();
            BasicArrayList tempList = this.getPreSelectedRTSLayersList();
            this.preSelectedRTSLayersList = this.selectedRTSLayersList;
            this.selectedRTSLayersList = tempList;
            this.logUtil.putF(JR.toString(new StringMaker().append_("Preselected: ").append_(JR.toString(this.preSelectedRTSLayersList))), this, "setSelectedRTSLayer");
        }
        if (!JR.same(selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance()))
        {
            this.selectedRTSLayersList.add(selectedLayer);
        }
        this.paintSelectedRTSLayersList = this.selectedRTSLayersList;
        }
    

        public virtual CollidableDestroyableDamageableLayer getLastSelectedRtsLayer()
        {
        if (this.isAnyRTSLayerSelected())
        {
            return ((CollidableDestroyableDamageableLayer)(Object)(this.selectedRTSLayersList.get(this.selectedRTSLayersList.size() - 1)));
        }
        else
        {
            return CollidableDestroyableDamageableLayer.getNullInstance();
        }
        }
    

        public virtual void selectAllPreselected()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Select all Preselected: ");
        stringBuffer.append_(JR.toString(this.preSelectedRTSLayersList));
        this.logUtil.putF(JR.toString(stringBuffer), this, "selectAllPreselected");
        for (int32 index = this.preSelectedRTSLayersList.size() - 1; index >= 0; index--)
        {
            RTSLayer rtsLayer = ((RTSLayer)(Object)(this.preSelectedRTSLayersList.get(index)));
            rtsLayer.select();
        }
        }
    

        public virtual void deselectAllPreselected()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Deselect all Preselected: ");
        stringBuffer.append_(JR.toString(this.preSelectedRTSLayersList));
        this.logUtil.putF(JR.toString(stringBuffer), this, "deselectAllPreselected");
        for (int32 index = this.preSelectedRTSLayersList.size() - 1; index >= 0; index--)
        {
            RTSLayer rtsLayer = ((RTSLayer)(Object)(this.preSelectedRTSLayersList.get(index)));
            rtsLayer.deselect();
        }
        this.preSelectedRTSLayersList.clear();
        }
    

        public virtual void deselectAll()
        {
        for (int32 index = this.selectedRTSLayersList.size() - 1; index >= 0; index--)
        {
            RTSLayer rtsLayer = ((RTSLayer)(Object)(this.selectedRTSLayersList.get(index)));
            rtsLayer.deselect();
        }
        }
    

        public virtual bool isAnyRTSLayerSelected()
        {
        if (this.selectedRTSLayersList.size() == 0)
        {
            return false;
        }
        return true;
        }
    

        public virtual BasicArrayList getPaintSelectedRTSLayersList()
        {
        return this.paintSelectedRTSLayersList;
        }
    

        public virtual BasicArrayList getPreSelectedRTSLayersList()
        {
        return this.preSelectedRTSLayersList;
        }
    }
}

