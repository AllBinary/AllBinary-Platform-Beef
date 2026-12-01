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

    public class IconLayer : AllBinaryLayer
    {
        public Animation animationInterface;
        public static IconLayer NULL_ICON_LAYER;

        static this()
        {
            IconLayer.NULL_ICON_LAYER = new IconLayer(NullAnimationFactory.getFactoryInstance().getInstance(0), 0, 0);
        }
    

        public this(Animation animationInterface, int32 width, int32 height) : base(StringUtil.getInstance().EMPTY_STRING, new Rectangle(PointFactory.getInstance().ZERO_ZERO, width, height), ViewPosition.getInstanceD())
        {
        
        this.animationInterface = animationInterface;
        }
    

        public override void paint(Graphics graphics)
        {
        this.animationInterface.paintXY(graphics, this.x, this.y);
        }
    

        public override void paintThreed(Graphics graphics)
        {
        this.animationInterface.paintThreedXYZ(graphics, this.x, this.y, this.z);
        }
    

        public virtual Animation getAnimationInterface()
        {
        return this.animationInterface;
        }
    }
}

