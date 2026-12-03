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

    public class RTSPlayerGameInput : PlayerGameInput
    {
        public GameInputProcessor[] inputProcessorArray;
        public GameInputProcessor[] removeInputProcessorArray;
        public BasicArrayList inputList;
        public bool isSingleKeyProcessing;
        public AllBinaryGameCanvas gameCanvas;
        public BasicArrayList motionGestureInputList;
        public ScrollMapPlayerGameInput scrollPlayerGameInput;
        public SelectedRTSLayersPlayerGameInput selectedRTSLayerPlayerGameInput;
        public RTSLayerInfoPaintable towerInfoPaintable;
        public RTSPlayerLayerInterface rtsPlayerLayerInterface;
        public LayerPositionFinderInterface layerPositionFinderInterface;
        public RTSFormInput selectedRtsFormInput;

        public void jfields_RTSPlayerGameInput()
        {
            this.inputProcessorArray = new GameInputProcessor[InputFactory.getInstance().MAX];
            this.removeInputProcessorArray = new GameInputProcessor[InputFactory.getInstance().MAX];
            this.isSingleKeyProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) || Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS);
            this.motionGestureInputList = new BasicArrayListD();
            this.selectedRtsFormInput = NullRTSFormInputFactory.getInstance();
        }
    

        public this(AllBinaryGameCanvas gameCanvas, BasicArrayList inputList, int32 playerInputId, RTSLayerInfoPaintable towerInfoPaintable, RTSPlayerLayerInterface rtsPlayerLayerInterface, LayerPositionFinderInterface layerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface selectRTSLayerVisitorFactoryInterface) : base(inputList, new BasicArrayListD(), playerInputId)
        {
            this.jfields_RTSPlayerGameInput();
        
        this.initInputProcessors();
        this.gameCanvas = gameCanvas;
        this.inputList = inputList;
        this.towerInfoPaintable = towerInfoPaintable;
        this.rtsPlayerLayerInterface = rtsPlayerLayerInterface;
        this.selectedRTSLayerPlayerGameInput = new SelectedRTSLayersPlayerGameInput(this.getRTSLayerInfoPaintable(), this.getRtsPlayerLayerInterface(), this.inputList, playerInputId, selectRTSLayerVisitorFactoryInterface);
        if (!JR.same(this.rtsPlayerLayerInterface, NullRTSLayer.NULL_RTS_LAYER))
        {
            this.setSelectedRtsFormInput(this.rtsPlayerLayerInterface.getRTSFormInput());
        }
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(this.gameCanvas.getLayerManager()));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.scrollPlayerGameInput = new ScrollMapPlayerGameInput(geographicMapInterface, this.inputList, playerInputId);
        this.layerPositionFinderInterface = layerPositionFinderInterface;
        }
    

        public virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        this.selectedRTSLayerPlayerGameInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        if (!JR.same(this.selectedRtsFormInput, NullRTSFormInputFactory.getInstance()))
        {
            this.selectedRtsFormInput.setAllBinaryGameLayerManager(allBinaryGameLayerManager);
        }
        }
    

        public virtual void onDisplayChangeEvent(DisplayChangeEvent displayChangeEvent)
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, "onDisplayChangeEvent");
            this.getRTSLayerInfoPaintable().update();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "onDisplayChangeEvent", e);
        }
        }
    

        public virtual void left()
        {
        this.rtsPlayerLayerInterface.getCurrentScrollSelectionForm().processInputKey(Canvas.LEFT);
        }
    

        public virtual void right()
        {
        this.rtsPlayerLayerInterface.getCurrentScrollSelectionForm().processInputKey(Canvas.RIGHT);
        }
    

        public virtual void initInputProcessors()
        {
        this.inputProcessorArray[Canvas.LEFT] = new RTSPlayerLeftGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM0] = this.inputProcessorArray[Canvas.LEFT];
        this.inputProcessorArray[Canvas.RIGHT] = new RTSPlayerRightGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_POUND] = this.inputProcessorArray[Canvas.RIGHT];
        this.removeInputProcessorArray[Canvas.KEY_NUM1] = new RTSPlayerFireGameInputProcessor(this);
        this.removeInputProcessorArray[Canvas.KEY_NUM3] = this.removeInputProcessorArray[Canvas.KEY_NUM1];
        this.removeInputProcessorArray[Canvas.KEY_NUM3] = this.removeInputProcessorArray[Canvas.KEY_NUM1];
        this.removeInputProcessorArray[Canvas.LEFT] = this.removeInputProcessorArray[Canvas.KEY_NUM1];
        this.removeInputProcessorArray[Canvas.RIGHT] = this.removeInputProcessorArray[Canvas.KEY_NUM1];
        this.removeInputProcessorArray[Canvas.KEY_NUM0] = this.removeInputProcessorArray[Canvas.KEY_NUM1];
        this.removeInputProcessorArray[Canvas.KEY_POUND] = this.removeInputProcessorArray[Canvas.KEY_NUM1];
        GameInputProcessorUtil.init(this.inputProcessorArray);
        GameInputProcessorUtil.init(this.removeInputProcessorArray);
        }
    

        public virtual void processInput(AllBinaryLayerManager layerManager)
        {
        {
            this.processMotionInput(layerManager);
            int32 size = this.inputList.size();
            int32 key = 0;
            for (int32 index = 0; index < size; index++)
            {
                GameKeyEvent gameKeyEvent = ((GameKeyEvent)(Object)(this.inputList.get(index)));
                key = gameKeyEvent.getKey();
                this.getScrollPlayerGameInput().processInputKey(key);
                this.getSelectedBuildingPlayerGameInput().processInputKey(key);
                this.inputProcessorArray[key].processEvent(layerManager, gameKeyEvent);
                this.removeInputProcessorArray[key].processEvent(layerManager, gameKeyEvent);
            }
            if (this.isIsSingleKeyProcessing())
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
    

        public virtual void processMotionInput(AllBinaryLayerManager layerManager)
        {
        }
    

        public virtual void select(MotionGestureEvent motionGestureEvent)
        {
        GPoint point = motionGestureEvent.getCurrentPoint();
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(this.gameCanvas.getLayerManager()));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        int32 x = point.getX() + allBinaryTiledLayer.getXP();
        int32 y = point.getY() + allBinaryTiledLayer.getYP();
        GeographicMapCellPosition geographicMapCellPosition = geographicMapInterface.getCellPositionAtXYNoThrow(x, y);
        if (!JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        {
            SecondaryPlayerQueueFactory.getInstance().add(SelectSound.getInstance());
            AllBinaryLayer layer = this.layerPositionFinderInterface.getLayerInterface(geographicMapCellPosition);
            if (JR.same(layer, AllBinaryLayer.NULL_ALLBINARY_LAYER))
            {
                layer = CollidableDestroyableDamageableLayer.getNullInstance();
            }
            else
            {
                geographicMapCellPosition = geographicMapInterface.getCellPositionAtXY(layer.getXP(), layer.getYP());
            }
            CollidableDestroyableDamageableLayer foundRTSLayer = ((CollidableDestroyableDamageableLayer)(Object)(layer));
            this.setSelectedRTSLayer(foundRTSLayer, geographicMapCellPosition);
        }
        else
        {
            CommonLabels commonLabels = CommonLabels.getInstance();
            this.logUtil.putF(JR.toString(new StringMaker().append_("Off Of Map -").append_(commonLabels.WIDTH_LABEL).appendint(allBinaryTiledLayer.getWidth()).append_(commonLabels.HEIGHT_LABEL).appendint(allBinaryTiledLayer.getHeight())), this, "select");
        }
        }
    

        public virtual void setSelectedRTSLayer(CollidableDestroyableDamageableLayer rtsLayer, GeographicMapCellPosition geographicMapCellPosition)
        {
        this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtsLayer);
        }
    

        public virtual void paint(Graphics graphics)
        {
        GeographicMapCellPosition geographicMapCellPosition = this.getSelectedRtsFormInput().getSelectedGeographicCellPosition();
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(this.gameCanvas.getLayerManager()));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        graphics.setColor(BasicColorFactory.getInstance().GREEN.intValue());
        BasicArrayList list = this.getSelectedBuildingPlayerGameInput().getPaintSelectedRTSLayersList();
        int32 width = 0;
        int32 height = 0;
        if (list.size() > 0)
        {
            for (int32 index = list.size() - 1; index >= 0; index--)
            {
                RTSLayer rtsLayer = ((RTSLayer)(Object)(list.get(index)));
                width = rtsLayer.getWidth();
                height = rtsLayer.getHeight();
                graphics.drawRect(rtsLayer.getXP() - allBinaryTiledLayer.getXP(), rtsLayer.getYP() - allBinaryTiledLayer.getYP(), width, height);
            }
        }
        else if (!JR.same(geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION))
        {
            GPoint point = geographicMapCellPosition.getPoint();
            width = allBinaryTiledLayer.getCellWidth();
            height = allBinaryTiledLayer.getCellHeight();
            graphics.drawRect(point.getX() - allBinaryTiledLayer.getXP(), point.getY() - allBinaryTiledLayer.getYP(), width, height);
        }
        }
    

        public virtual void updatePaintable()
        {
        }
    

        public virtual SelectedRTSLayersPlayerGameInput getSelectedBuildingPlayerGameInput()
        {
        return this.selectedRTSLayerPlayerGameInput;
        }
    

        public virtual RTSFormInput getSelectedRtsFormInput()
        {
        return this.selectedRtsFormInput;
        }
    

        public virtual void setSelectedRtsFormInput(RTSFormInput selectedRtsFormInput)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_("RTSFormInput: ").append_(StringUtil.getInstance().toString(selectedRtsFormInput))), this, "setSelectedRtsFormInput");
        this.selectedRtsFormInput = selectedRtsFormInput;
        }
    

        public virtual RTSPlayerLayerInterface getRtsPlayerLayerInterface()
        {
        return this.rtsPlayerLayerInterface;
        }
    

        public virtual RTSLayerInfoPaintable getRTSLayerInfoPaintable()
        {
        return this.towerInfoPaintable;
        }
    

        public virtual BasicArrayList getMotionGestureInputList()
        {
        return this.motionGestureInputList;
        }
    

        public virtual AllBinaryGameCanvas getGameCanvas()
        {
        return this.gameCanvas;
        }
    

        public virtual bool isIsSingleKeyProcessing()
        {
        return this.isSingleKeyProcessing;
        }
    

        public virtual ScrollMapPlayerGameInput getScrollPlayerGameInput()
        {
        return this.scrollPlayerGameInput;
        }
    }
}

