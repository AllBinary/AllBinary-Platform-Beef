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

    public class RectangleLayerBounds : LayerBounds
    {
    

        public this(Rectangle rectangle) : base(rectangle)
        {
        
        }
    

        public override void visit(BoundsVisitorInterface boundsVisitorInterface)
        {
        if (boundsVisitorInterface.getX() > this.rectangle.getMaxX())
        {
            boundsVisitorInterface.maxX();
        }
        if (boundsVisitorInterface.getY() > this.rectangle.getMaxY())
        {
            boundsVisitorInterface.maxY();
        }
        if (boundsVisitorInterface.getX() < this.rectangle.getPoint().getX())
        {
            boundsVisitorInterface.minX();
        }
        if (boundsVisitorInterface.getY() < this.rectangle.getPoint().getY())
        {
            boundsVisitorInterface.minY();
        }
        }
    }
}

