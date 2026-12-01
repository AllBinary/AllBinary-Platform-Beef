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

    public class BoundBounceAI : BasicAI
    {
        public int32 currentRelativeAngle;
        public LayerBounds layerBounds;
        public BoundsVisitorInterface boundsVisitorInterface;

        public void jfields_BoundBounceAI()
        {
            this.currentRelativeAngle = 0;
        }
    

        public this(AllBinaryLayer ownerLayerInterface, GameInput gameInput, LayerBounds layerBounds, BoundsVisitorInterface boundsVisitorInterface) : base(ownerLayerInterface, gameInput)
        {
            this.jfields_BoundBounceAI();
        
        this.layerBounds = layerBounds;
        this.boundsVisitorInterface = boundsVisitorInterface;
        }
    

        public virtual void paint(Graphics graphics)
        {
        Rectangle rectange = this.layerBounds.getRectangleP();
        graphics.drawRect(rectange.getPoint().getX(), rectange.getPoint().getY(), rectange.getWidth(), rectange.getHeight());
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        this.layerBounds.visit(this.boundsVisitorInterface);
        }
    }
}

