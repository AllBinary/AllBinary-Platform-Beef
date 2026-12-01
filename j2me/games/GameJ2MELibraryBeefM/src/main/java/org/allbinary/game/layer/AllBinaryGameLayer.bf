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

    public class AllBinaryGameLayer : AllBinaryLayer, ViewPositionEventListenerInterface, OpenGLSurfaceChangedInterface
    {
        public CommonStrings commonStrings;
        public BasicColorSetUtil basicSetColorUtil;
        public BasicColor RED;
        public Paintable paintable;
        public BasicArrayList gameKeyEventList;

        public void jfields_AllBinaryGameLayer()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.basicSetColorUtil = BasicColorSetUtil.getInstance();
            this.RED = BasicColorFactory.getInstance().RED;
            this.paintable = AllBinaryGameLayer.createPaintable();
            this.gameKeyEventList = new BasicArrayListD();
        }
    

        public static Paintable createPaintable()
        {
        if (SWTUtil.isSWT)
        {
            return new SWTBlackPaintable();
        }
        return NullPaintable.getInstance();
        }
    

        public this(String name, Rectangle layerInfo, ViewPositionBase viewPosition) : base(name, layerInfo, viewPosition)
        {
            this.jfields_AllBinaryGameLayer();
        
        }
    

        public virtual void set(GL gl)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual void move()
        {
        }
    

        public virtual BasicArrayList getGameKeyEventList()
        {
        return this.gameKeyEventList;
        }
    

        public virtual void processInput(AllBinaryLayerManager allBinaryLayerManager)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onViewPositionChangeEvent()
        {
        this.onChangeEvent(this.viewPositionEvent);
        }
    

        public override void onChangeEvent(ViewPositionEvent layerManagerEvent)
        {
        if (GameLayerUtil.isOnScreen(this))
        {
            this.setVisible(true);
        }
        else
        {
            this.setVisible(false);
        }
        }
    

        public virtual void paintFirst(Graphics graphics)
        {
        this.paintable.paint(graphics);
        }
    

        public virtual void paintDebug(Graphics graphics)
        {
        ViewPositionBase viewPosition = this.getViewPosition();
        int32 viewX = viewPosition.getX();
        int32 viewY = viewPosition.getY();
        this.basicSetColorUtil.setBasicColorP(graphics, this.RED);
        graphics.drawRect(viewX, viewY, this.getWidth(), this.getHeight());
        }
    

        public virtual void setWidth(int32 width)
        {
        base.setLayerWidth(width);
        this.setHalfWidth(width >> 1);
        }
    

        public virtual void setHeight(int32 height)
        {
        base.setLayerHeight(height);
        this.setHalfHeight(height >> 1);
        }
    }
}

