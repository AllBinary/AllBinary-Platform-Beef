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

    public class HumanRTSPlayerGameInput : RTSPlayerGameInput, BaseMotionGestureEventListener
    {
        public bool isDragging;
        public GameStateFactory gameStateFactory;
        public RectangleCollisionUtil rectangleCollisionUtil;
        public TouchMotionGestureFactory touchMotionGestureFactory;
        public MotionGestureInput PRESSED;
        public MotionGestureInput RELEASED;
        public TouchButtonsBuilderFactory touchButtonsBuilderFactory;
        public GameNotificationEvent notYoursGameNotificationEvent;
        public CollidableDestroyableDamageableLayer selectedRtsLayer;
        public GPoint startPoint;
        public GPoint endPoint;
        public String POSSIBLE;
        public String AT;
        public String METHOD;
        public String ADDING;
        public String SPACE;
        public MultiSelectPaintable multiSelectPaintable;

        public void jfields_HumanRTSPlayerGameInput()
        {
            this.isDragging = false;
            this.gameStateFactory = GameStateFactory.getInstance();
            this.rectangleCollisionUtil = RectangleCollisionUtil.getInstance();
            this.touchMotionGestureFactory = TouchMotionGestureFactory.getInstance();
            this.PRESSED = this.touchMotionGestureFactory.PRESSED;
            this.RELEASED = this.touchMotionGestureFactory.RELEASED;
            this.selectedRtsLayer = CollidableDestroyableDamageableLayer.getNullInstance();
            this.startPoint = PointFactory.getInstance().ZERO_ZERO;
            this.endPoint = PointFactory.getInstance().ZERO_ZERO;
            this.POSSIBLE = "Possible: ";
            this.AT = "At: ";
            this.METHOD = "makeSelection";
            this.ADDING = "Adding: ";
            this.SPACE = CommonSeps.getInstance().SPACE;
            this.multiSelectPaintable = new MultiSelectPaintable();
        }
    

        public this(AllBinaryGameCanvas gameCanvas, BasicArrayList inputList, int32 playerInputId, RTSLayerInfoPaintable towerInfoPaintable, RTSPlayerLayerInterface rtsPlayerLayerInterface, LayerPositionFinderInterface layerPositionFinderInterface, SelectRTSLayerVisitorFactoryInterface selectRTSLayerVisitorFactoryInterface, TouchButtonsBuilderFactory touchButtonsBuilderFactory) : base(gameCanvas, inputList, playerInputId, towerInfoPaintable, rtsPlayerLayerInterface, layerPositionFinderInterface, selectRTSLayerVisitorFactoryInterface)
        {
            this.jfields_HumanRTSPlayerGameInput();
        
        this.touchButtonsBuilderFactory = touchButtonsBuilderFactory;
        BasicColorFactory basicColorFactory = BasicColorFactory.getInstance();
        this.notYoursGameNotificationEvent = new GameNotificationEvent(this, RTSGameStrings.getInstance().NOT_YOURS, SmallIntegerSingletonFactory.getInstance().getAt(2), basicColorFactory.PINK, BooleanFactory.getInstance().FALSE);
        BasicMotionGesturesHandler.getInstance().addListenerInterface(this);
        }
    

        public override void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(allBinaryGameLayerManager));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        this.notYoursGameNotificationEvent.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
        }
    

        public bool processDraggingMotionInput(AllBinaryLayerManager layerManager)
        {
        MotionGestureEvent motionGestureEvent = ((MotionGestureEvent)(Object)(this.getMotionGestureInputList().get(this.getMotionGestureInputList().size() - 1)));
        MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
        RTSFormInput rtsFormInput = this.getSelectedRtsFormInput();
        if (JR.same(motionGestureInput, this.PRESSED))
        {
            GPoint point = motionGestureEvent.getCurrentPoint();
            if (this.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point))
            {
                this.isDragging = rtsFormInput.processSticky(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
            }
        }
        else if (JR.same(motionGestureInput, this.RELEASED))
        {
            GPoint point = motionGestureEvent.getCurrentPoint();
            if (this.getRtsPlayerLayerInterface().getCurrentScrollSelectionForm().isInForm(point))
            {
                rtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
            }
            else if (rtsFormInput.isStickyItemSelected())
            {
                RTSFormInput previousRtsFormInput = rtsFormInput;
                this.select(motionGestureEvent);
                this.getSelectedBuildingPlayerGameInput().selectAllPreselected();
                previousRtsFormInput.processAtPoint(this.getSelectedRtsLayer(), this.getRtsPlayerLayerInterface(), layerManager, point);
                this.getSelectedBuildingPlayerGameInput().deselectAllPreselected();
            }
            else
            {
                this.select(motionGestureEvent);
            }
            rtsFormInput.setStickyItemSelected(false);
            rtsFormInput.setSelectedStickyItem(ABCustomItem.getNullInstance());
            rtsFormInput.setSelectedStickyItemIndex(-1);
            return true;
        }
        return false;
        }
    

        public void makeSelection()
        {
        BasicArrayList rtsLayerList = this.getRtsPlayerLayerInterface().getPlayerOwnedRTSLayers().rtsLayerList;
        int32 rectX1 = this.startPoint.getX();
        int32 rectY1 = this.startPoint.getY();
        int32 rectX2 = this.endPoint.getX();
        int32 rectY2 = this.endPoint.getY();
        if (rectX1 > rectX2)
        {
            rectX2 = rectX1;
            rectX1 = this.endPoint.getX();
        }
        if (rectY1 > rectY2)
        {
            rectY2 = rectY1;
            rectY1 = this.endPoint.getY();
        }
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.AT);
        stringBuffer.appendint(rectX1);
        stringBuffer.append_(this.SPACE);
        stringBuffer.appendint(rectY1);
        stringBuffer.append_(this.SPACE);
        stringBuffer.appendint(rectX2);
        stringBuffer.append_(this.SPACE);
        stringBuffer.appendint(rectY2);
        this.logUtil.putF(JR.toString(stringBuffer), this, this.METHOD);
        RTSLayer rtsLayer = null;
        for (int32 index = rtsLayerList.size() - 1; index >= 0; index--)
        {
            rtsLayer = ((RTSLayer)(Object)(rtsLayerList.get(index)));
            stringBuffer.delete_(0, stringBuffer.length());
            ViewPositionBase viewPosition = rtsLayer.getViewPosition();
            stringBuffer.append_(this.POSSIBLE);
            stringBuffer.append_(rtsLayer.getName());
            stringBuffer.append_(this.SPACE);
            stringBuffer.append_(this.AT);
            stringBuffer.appendint((viewPosition.getX() + rtsLayer.getHalfWidth()));
            stringBuffer.append_(this.SPACE);
            stringBuffer.appendint((viewPosition.getY() + rtsLayer.getHalfHeight()));
            this.logUtil.putF(JR.toString(stringBuffer), this, this.METHOD);
            if (this.rectangleCollisionUtil.isInside(rectX1, rectY1, rectX2, rectY2, viewPosition.getX() + rtsLayer.getHalfWidth(), viewPosition.getY() + rtsLayer.getHalfHeight()))
            {
                this.logUtil.putF(JR.toString(new StringMaker().append_(this.ADDING).append_(rtsLayer.getName())), this, this.METHOD);
                rtsLayer.select();
                this.getSelectedBuildingPlayerGameInput().addSelectedRTSLayer(rtsLayer);
            }
        }
        CollidableDestroyableDamageableLayer gameLayer = this.getSelectedBuildingPlayerGameInput().getLastSelectedRtsLayer();
        if (!JR.same(gameLayer, CollidableDestroyableDamageableLayer.getNullInstance()))
        {
            RTSLayer lastRTSLayer = ((RTSLayer)(Object)(gameLayer));
            if (!JR.same(lastRTSLayer.getScrollSelectionForm(), ScrollSelectionForm.getNullScrollSelectionForm()))
            {
                this.updateForm(lastRTSLayer.getScrollSelectionForm(), lastRTSLayer.getRTSFormInput());
                this.setSelectedRtsLayer(lastRTSLayer);
            }
        }
        this.updatePaintable();
        }
    

        public void processSelectionBoxMotionInput(AllBinaryLayerManager layerManager)
        {
        for (int32 index = this.getMotionGestureInputList().size() - 1; index >= 0; index--)
        {
            MotionGestureEvent motionGestureEvent = ((MotionGestureEvent)(Object)(this.getMotionGestureInputList().get(index)));
            MotionGestureInput motionGestureInput = motionGestureEvent.getMotionGesture();
            GPoint point = motionGestureEvent.getCurrentPoint();
            if (JR.same(motionGestureInput, this.touchMotionGestureFactory.PRESSED))
            {
                this.startPoint = point;
                this.endPoint = point;
            }
            else if (JR.same(motionGestureInput, this.touchMotionGestureFactory.RELEASED))
            {
                this.endPoint = point;
                this.makeSelection();
                this.startPoint = PointFactory.getInstance().ZERO_ZERO;
                this.endPoint = PointFactory.getInstance().ZERO_ZERO;
            }
            else
            {
                this.endPoint = point;
            }
        }
        }
    

        public override void processMotionInput(AllBinaryLayerManager layerManager)
        {
        if (this.getMotionGestureInputList().size() > 0)
        {
            bool endDrag = this.processDraggingMotionInput(layerManager);
            if (!(this.isDragging))
            {
                this.processSelectionBoxMotionInput(layerManager);
            }
            if (endDrag)
            {
                this.isDragging = false;
            }
        }
        this.getMotionGestureInputList().clear();
        }
    

        public override void setSelectedRtsFormInput(RTSFormInput selectedRtsFormInput)
        {
        LogUtil logUtil = LogUtil.getInstance();
        this.logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().START).append_(StringUtil.getInstance().toString(selectedRtsFormInput))), this, "setSelectedRtsFormInput");
        base.setSelectedRtsFormInput(selectedRtsFormInput);
        this.setSelectedRtsLayer(CollidableDestroyableDamageableLayer.getNullInstance());
        }
    

        public void updateFormForLayer(RTSLayer rtsLayer)
        {
        ScrollSelectionForm scrollSelectionForm = rtsLayer.getScrollSelectionForm();
        if ((!JR.same(scrollSelectionForm, ScrollSelectionForm.getNullScrollSelectionForm())) && (this.getRtsPlayerLayerInterface().getGroupInterface()[0] == rtsLayer.getGroupInterface()[0]))
        {
            this.updateForm(scrollSelectionForm, rtsLayer.getRTSFormInput());
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance());
            this.setSelectedRtsLayer(rtsLayer);
        }
        else
        {
            this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(this.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm());
            this.setSelectedRtsFormInput(this.getRtsPlayerLayerInterface().getRTSFormInput());
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance());
        }
        }
    

        public void updateForm(ScrollSelectionForm scrollSelectionForm, RTSFormInput rtfFormInput)
        {
        this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(scrollSelectionForm);
        this.setSelectedRtsFormInput(rtfFormInput);
        }
    

        public override void setSelectedRTSLayer(CollidableDestroyableDamageableLayer rtSLayer, GeographicMapCellPosition geographicMapCellPosition)
        {
        if ((!JR.same(rtSLayer, CollidableDestroyableDamageableLayer.getNullInstance())) && (this.getRtsPlayerLayerInterface().getGroupInterface()[0] != rtSLayer.getGroupInterface()[0]))
        {
            this.getRtsPlayerLayerInterface().add(ErrorSound.getInstance());
            GameNotificationEventHandler.getInstance().fireEvent(this.notYoursGameNotificationEvent);
            return;
        }
        AllBinaryGameCanvas gameCanvas = this.getGameCanvas();
        if (!JR.same(rtSLayer, CollidableDestroyableDamageableLayer.getNullInstance()))
        {
            this.getRtsPlayerLayerInterface().add(SelectBuildingSound.getInstance());
            RTSLayer rtsLayer = ((RTSLayer)(Object)(rtSLayer));
            rtsLayer.select();
            this.updateFormForLayer(rtsLayer);
            if (JR.same(gameCanvas.getGameState(), this.gameStateFactory.PLAYING_GAME_STATE))
            {
                if (rtsLayer.isSelfUpgradeable())
                {
                    gameCanvas.updateCurrentTouchInputFactory(new RTSTouchButtonsBuilder());
                }
                else
                {
                    gameCanvas.updateCurrentTouchInputFactory(new NoBuildingSelectedTouchButtonsBuilder());
                }
            }
            else
            {
                EndLevelTouchButtonsBuilder endLevelTouchButtonsBuilder = new EndLevelTouchButtonsBuilder();
                if (this.touchButtonsBuilderFactory != null)
                {
                    endLevelTouchButtonsBuilder.add(this.touchButtonsBuilderFactory.getInstance());
                }
                gameCanvas.updateCurrentTouchInputFactory(endLevelTouchButtonsBuilder);
            }
        }
        else
        {
            this.logUtil.putF("Set Player Default Form", this, "setSelectedRTSLayer");
            this.getRtsPlayerLayerInterface().setCurrentScrollSelectionForm(this.getRtsPlayerLayerInterface().getBuildingScrollSelectionForm());
            this.setSelectedRtsFormInput(this.getRtsPlayerLayerInterface().getRTSFormInput());
            this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(CollidableDestroyableDamageableLayer.getNullInstance());
            if (JR.same(gameCanvas.getGameState(), this.gameStateFactory.PLAYING_GAME_STATE))
            {
                gameCanvas.updateCurrentTouchInputFactory(new NoBuildingSelectedTouchButtonsBuilder());
            }
            else
            {
                EndLevelNoBuildingSelectedTouchButtonsBuilder endLevelNoBuildingSelectedTouchButtonsBuilder = new EndLevelNoBuildingSelectedTouchButtonsBuilder();
                if (this.touchButtonsBuilderFactory != null)
                {
                    endLevelNoBuildingSelectedTouchButtonsBuilder.add(this.touchButtonsBuilderFactory.getInstance());
                }
                gameCanvas.updateCurrentTouchInputFactory(endLevelNoBuildingSelectedTouchButtonsBuilder);
            }
        }
        this.getSelectedRtsFormInput().setSelectedGeographicCellPosition(geographicMapCellPosition);
        this.getSelectedBuildingPlayerGameInput().setSelectedRTSLayer(rtSLayer);
        this.updatePaintable();
        }
    

        public override void updatePaintable()
        {
        BasicArrayList list = this.getSelectedBuildingPlayerGameInput().getSelectedBasicArrayList();
        if (list.size() > 1)
        {
            GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(this.getGameCanvas()));
            BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
            this.multiSelectPaintable.setBasicColorP(geographicMapInterface.getForegroundBasicColor());
            this.multiSelectPaintable.update(list);
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(this.multiSelectPaintable);
        }
        else if (list.size() == 1)
        {
            RTSLayer rtsLayer = ((RTSLayer)(Object)(list.get(0)));
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoSelection(rtsLayer.createHudPaintable());
        }
        else
        {
            this.getRTSLayerInfoPaintable().updateRTSLayerInfoInit(NullInitUpdatePaintable.getInstance());
        }
        }
    

        public override void paint(Graphics graphics)
        {
        base.paint(graphics);
        if ((!JR.same(this.startPoint, PointFactory.getInstance().ZERO_ZERO)) && (!JR.same(this.endPoint, PointFactory.getInstance().ZERO_ZERO)))
        {
            graphics.setColor(BasicColorFactory.getInstance().RED.intValue());
            int32 rectX1 = this.startPoint.getX();
            int32 rectY1 = this.startPoint.getY();
            int32 rectX2 = this.endPoint.getX();
            int32 rectY2 = this.endPoint.getY();
            if (rectX1 > rectX2)
            {
                rectX2 = rectX1;
                rectX1 = this.endPoint.getX();
            }
            if (rectY1 > rectY2)
            {
                rectY2 = rectY1;
                rectY1 = this.endPoint.getY();
            }
            graphics.drawRect(rectX1, rectY1, rectX2 - rectX1, rectY2 - rectY1);
        }
        }
    

        public virtual void onMotionGestureEvent(MotionGestureEvent motionGestureEvent)
        {
        this.getMotionGestureInputList().add(motionGestureEvent);
        }
    

        public virtual void onScrolledMotionGestureEvent(MotionGestureEvent motionGestureEvent)
        {
        }
    

        public CollidableDestroyableDamageableLayer getSelectedRtsLayer()
        {
        return this.selectedRtsLayer;
        }
    

        public void setSelectedRtsLayer(CollidableDestroyableDamageableLayer selectedRtsLayer)
        {
        this.selectedRtsLayer = selectedRtsLayer;
        }
    }
}

