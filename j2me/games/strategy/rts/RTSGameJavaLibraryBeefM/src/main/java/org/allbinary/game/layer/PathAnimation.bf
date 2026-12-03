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

    public class PathAnimation : Animation
    {
        public LogUtil logUtil;
        public LinePathAnimation linePathAnimation;
        public PathFindingLayerInterface pathFindingLayer;
        public AllBinaryGameLayerManager allBinaryGameLayerManagerP;
        public BasicColor startColor;
        public BasicColor middleColor;
        public BasicColor endColor;

        public void jfields_PathAnimation()
        {
            this.logUtil = LogUtil.getInstance();
            this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance();
            this.startColor = BasicColorFactory.getInstance().RED;
            this.middleColor = BasicColorFactory.getInstance().BLUE;
            this.endColor = BasicColorFactory.getInstance().GREEN;
        }
    

        public this(PathFindingLayerInterface pathFindingLayer, LinePathAnimation linePathAnimation)
        {
            this.jfields_PathAnimation();
        this.pathFindingLayer = pathFindingLayer;
        this.linePathAnimation = linePathAnimation;
        }
    

        public virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
        }
    

        public override void nextFrame()
        {
        }
    

        public override void paintXY(Graphics graphics, int32 x, int32 y)
        {
        {
            WaypointBehaviorBase waypointBehaviorBase = this.pathFindingLayer.getWaypointBehavior();
            if (waypointBehaviorBase != null)
            {
                GeographicMapCellHistory geographicMapCellHistory = waypointBehaviorBase.getCurrentGeographicMapCellHistory();
                BasicArrayList list = geographicMapCellHistory.getTracked();
                int32 size = list.size();
                if (size > 0)
                {
                    GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(this.allBinaryGameLayerManagerP));
                    BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
                    AllBinaryTiledLayer tiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
                    GeographicMapCellPosition geographicMapCellPosition = SimpleGeographicMapCellPositionFactory.NULL_GEOGRAPHIC_MAP_CELL_POSITION;
                    GPoint nextPoint = null;
                    GPoint point = null;
                    int32 start = size - 2;
                    for (int32 index = 0; index < (size - 1); index++)
                    {
                        if (index == start)
                        {
                            this.setBasicColorP(this.startColor);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        }
                        else if (geographicMapCellHistory.isVisited(geographicMapCellPosition))
                        {
                            this.setBasicColorP(this.endColor);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        }
                        else
                        {
                            this.setBasicColorP(this.middleColor);
                            this.basicSetColorUtil.setBasicColorP3(graphics, this.getBasicColorP(), this.getColor());
                        }
                        geographicMapCellPosition = ((GeographicMapCellPosition)(Object)(list.get(index)));
                        point = geographicMapCellPosition.getMidPoint();
                        geographicMapCellPosition = ((GeographicMapCellPosition)(Object)(list.get(index + 1)));
                        nextPoint = geographicMapCellPosition.getMidPoint();
                        this.linePathAnimation.paint(graphics, point, nextPoint, tiledLayer);
                    }
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.putF("Cleared Target", this, CanvasStrings.getInstance().PAINT);
        }
        }
    }
}

