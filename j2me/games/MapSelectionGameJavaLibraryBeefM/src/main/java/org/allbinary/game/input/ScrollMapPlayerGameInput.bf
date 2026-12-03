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

    public class ScrollMapPlayerGameInput : PlayerGameInput
    {
        public GameInputProcessor[] inputProcessorArray;
        public int32 border;
        public BasicArrayList inputList;
        public bool isSingleKeyProcessing;
        public BasicGeographicMap geographicMapInterface;
        public int32 maxBottom;
        public int32 maxRight;
        public ScrollMapEvent scrollMapEvent;

        public void jfields_ScrollMapPlayerGameInput()
        {
            this.inputProcessorArray = new GameInputProcessor[InputFactory.getInstance().MAX];
            this.border = 150;
            this.isSingleKeyProcessing = Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_REPEAT_PRESS) || Features.getInstance().isFeature(InputFeatureFactory.getInstance().SINGLE_KEY_PRESS);
            this.scrollMapEvent = new ScrollMapEvent(this);
        }
    

        public this(BasicGeographicMap geographicMapInterface, BasicArrayList list, int32 playerInputId) : base(list, new BasicArrayListD(), playerInputId)
        {
            this.jfields_ScrollMapPlayerGameInput();
        
        this.initInputProcessors();
        this.geographicMapInterface = geographicMapInterface;
        this.inputList = list;
        this.init();
        }
    

        public void move(int32 dx, int32 dy)
        {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        terrainTiledLayer.moveDXY(-((dx)), -((dy)));
        this.scrollMapEvent.setDxDy(-((dx)), -((dy)));
        ScrollMapEventHandler.getInstance().fireEvent(this.scrollMapEvent);
        }
    

        public virtual void init()
        {
        this.maxBottom = this.getSpecialHeight();
        this.maxRight = this.getSpecialWidth();
        }
    

        public virtual void scrollMiddleX()
        {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        this.move(-((terrainTiledLayer.getXP())), 0);
        if (terrainTiledLayer.getWidth() < displayInfo.getLastWidth())
        {
            int32 diffX = ((displayInfo.getLastWidth() - terrainTiledLayer.getWidth()) >> 1);
            this.move(-((diffX)), 0);
        }
        else
        {
            int32 diffX = ((terrainTiledLayer.getWidth() - displayInfo.getLastWidth()) >> 1);
            this.move(diffX, 0);
        }
        }
    

        public virtual void scrollY(int32 anchor)
        {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if (anchor == Graphics.TOP)
        {
            this.logUtil.putF("Top", this, "scrollY");
        }
        else if (anchor == Graphics.BOTTOM)
        {
            this.logUtil.putF("Bottom", this, "scrollY");
            int32 diffY = (terrainTiledLayer.getHeight() - displayInfo.getLastHeight());
            this.move(0, diffY);
        }
        else if (anchor == Graphics.VCENTER)
        {
            this.logUtil.putF("Center", this, "scrollY");
            int32 diffY = (terrainTiledLayer.getHeight() - displayInfo.getLastHeight()) / 2;
            this.move(0, diffY);
        }
        else
        {
            { JR.Throw(new JException("No Such Anchor Supported")); return; }
        }
        }
    

        public virtual void up()
        {
        int32 y = this.geographicMapInterface.getAllBinaryTiledLayer().getYP() - 10;
        if (this.keepOnMapMinY(y))
        {
            this.move(0, -10);
        }
        }
    

        public virtual void down()
        {
        int32 y = (-((this.geographicMapInterface.getAllBinaryTiledLayer().getYP()))) + 10;
        if (this.keepOnMapMaxY(y))
        {
            this.move(0, 10);
        }
        }
    

        public virtual void right()
        {
        int32 x = this.geographicMapInterface.getAllBinaryTiledLayer().getYP() + 10;
        if (this.keepOnMapMinX(x))
        {
            this.move(10, 0);
        }
        }
    

        public virtual void left()
        {
        int32 x = (-((this.geographicMapInterface.getAllBinaryTiledLayer().getYP()))) - 10;
        if (this.keepOnMapMaxX(x))
        {
            this.move(-10, 0);
        }
        }
    

        public virtual void initInputProcessors()
        {
        this.inputProcessorArray[Canvas.UP] = new ScrollMapUpGameInputProcessor(this);
        this.inputProcessorArray[Canvas.DOWN] = new ScrollMapDownGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM9] = new ScrollMapRightGameInputProcessor(this);
        this.inputProcessorArray[Canvas.KEY_NUM7] = new ScrollMapLeftGameInputProcessor(this);
        GameInputProcessorUtil.init(this.inputProcessorArray);
        }
    

        public virtual void processInputKey(int32 key)
        {
        this.inputProcessorArray[key].processEvent(AllBinaryGameLayerManager.getNullInstance(), GameKeyEvent.NONE);
        }
    

        public virtual void processInput(AllBinaryLayerManager layerManager)
        {
        {
            int32 size = this.inputList.size();
            int32 key = 0;
            for (int32 index = 0; index < size; index++)
            {
                GameKeyEvent gameKeyEvent = ((GameKeyEvent)(Object)(this.inputList.get(index)));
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
    

        public int32 getSpecialHeight()
        {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if (terrainTiledLayer.getHeight() > displayInfo.getLastHeight())
        {
            return terrainTiledLayer.getHeight() - displayInfo.getLastHeight();
        }
        else
        {
            return (displayInfo.getLastHeight() - terrainTiledLayer.getHeight()) + terrainTiledLayer.getCellHeight();
        }
        }
    

        public int32 getSpecialWidth()
        {
        AllBinaryTiledLayer terrainTiledLayer = this.geographicMapInterface.getAllBinaryTiledLayer();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        if (terrainTiledLayer.getWidth() > displayInfo.getLastWidth())
        {
            return terrainTiledLayer.getWidth() - displayInfo.getLastWidth();
        }
        else
        {
            return (displayInfo.getLastWidth() - terrainTiledLayer.getWidth()) + terrainTiledLayer.getCellWidth();
        }
        }
    

        public virtual bool keepOnMapMaxY(int32 newY)
        {
        int32 y = this.geographicMapInterface.getAllBinaryTiledLayer().getYP();
        if (y > (this.maxBottom + this.border))
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    

        public virtual bool keepOnMapMinY(int32 newY)
        {
        int32 y = this.geographicMapInterface.getAllBinaryTiledLayer().getYP();
        if (y < (-((this.border))))
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    

        public virtual bool keepOnMapMaxX(int32 newX)
        {
        int32 x = this.geographicMapInterface.getAllBinaryTiledLayer().getXP();
        if (x < ((-((this.maxRight))) - this.border))
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    

        public virtual bool keepOnMapMinX(int32 newX)
        {
        int32 x = this.geographicMapInterface.getAllBinaryTiledLayer().getXP();
        if (x > this.border)
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    }
}

