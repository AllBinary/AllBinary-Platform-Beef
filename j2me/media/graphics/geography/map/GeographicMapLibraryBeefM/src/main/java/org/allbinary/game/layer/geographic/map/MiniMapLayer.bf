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

    public class MiniMapLayer : AllBinaryLayer, GeographicMapCellPositionEventListenerInterface
    {
        public AllBinaryTiledLayer allBinaryTiledLayer;
        public BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory;
        public BasicArrayList list;
        public BasicArrayList basicColorList;
        public BasicArrayList positionList;
        public CircleFilledAnimation animationInterface;
    

        public this(BasicGeographicMap geographicMapInterface, ViewPositionBase viewPosition) : base(StringUtil.getInstance().EMPTY_STRING, new Rectangle(PointFactory.getInstance().createXY(0, viewPosition.getY()), geographicMapInterface.getAllBinaryTiledLayer().getWidth(), geographicMapInterface.getAllBinaryTiledLayer().getHeight()), viewPosition)
        {
        
        this.allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        this.geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
        this.animationInterface = new CircleFilledAnimation(this.allBinaryTiledLayer.getCellWidth(), this.allBinaryTiledLayer.getCellHeight(), BasicColorFactory.getInstance().WHITE);
        this.list = new BasicArrayListD();
        this.basicColorList = new BasicArrayListD();
        this.positionList = new BasicArrayListD();
        GeographicMapCellPositionEventHandler.getInstance().addListener(this);
        this.init();
        }
    

        public virtual void init()
        {
        this.allBinaryTiledLayer.setPosition(this.x, this.y, this.z);
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onRemoveGeographicMapCellPositionEvent(GeographicMapCellPositionEvent geographicMapCellPositionEvent)
        {
        ColorCompositeInterface colorCompositeInterface = ((ColorCompositeInterface)(Object)(geographicMapCellPositionEvent.getSource()));
        int32 index = this.list.indexOf(colorCompositeInterface);
        if (index >= 0)
        {
            this.list.removeAt(index);
            this.basicColorList.removeAt(index);
            this.positionList.removeAt(index);
        }
        }
    

        public virtual void onGeographicMapCellPositionEvent(GeographicMapCellPositionEvent geographicMapCellPositionEvent)
        {
        ColorCompositeInterface colorCompositeInterface = ((ColorCompositeInterface)(Object)(geographicMapCellPositionEvent.getSource()));
        int32 layerIndex = -1;
        int32 size = this.list.size();
        ColorCompositeInterface nextColorCompositeInterface = null;
        for (int32 index = 0; index < size; index++)
        {
            nextColorCompositeInterface = ((ColorCompositeInterface)(Object)(this.list.get(index)));
            if (JR.same(nextColorCompositeInterface, colorCompositeInterface))
            {
                layerIndex = index;
                break;
            }
        }
        GeographicMapCellPosition geographicMapCellPosition = this.geographicMapCellPositionFactory.getInstance(geographicMapCellPositionEvent.getGeographicMapCellPosition());
        GPoint point = geographicMapCellPosition.getPoint();
        if (layerIndex == (-1))
        {
            this.list.add(colorCompositeInterface);
            BasicColor basicColor = colorCompositeInterface.getBasicColorP();
            this.basicColorList.add(basicColor);
            this.positionList.add(point);
            layerIndex = this.basicColorList.size() - 1;
        }
        else
        {
            this.positionList.set(layerIndex, point);
        }
        }
    

        public virtual void paintDots(Graphics graphics)
        {
        BasicArrayList localPositionList = this.positionList;
        BasicArrayList localBasicColorList = this.basicColorList;
        int32 length = localPositionList.size();
        GPoint point = null;
        BasicColor basicColor = null;
        for (int32 index = length; (--index) >= 0; )
        {
            point = ((GPoint)(Object)(localPositionList.get(index)));
            basicColor = ((BasicColor)(Object)(localBasicColorList.get(index)));
            graphics.setColor(basicColor.intValue());
            this.animationInterface.setBasicColorP(basicColor);
            this.animationInterface.paintXY(graphics, point.getX() + this.x, point.getY() + this.y);
        }
        }
    

        public override void paint(Graphics graphics)
        {
        this.allBinaryTiledLayer.paint(graphics);
        this.paintDots(graphics);
        }
    }
}

