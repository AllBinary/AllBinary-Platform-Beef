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

    public class AnimationDamageFloaters : DamageFloaters
    {
        public LogUtil logUtil;
        public AllBinaryLayer layerInterface;
        public IndexedAnimation[] animationInterfaceArray;
        public CircularIndexUtil circularIndexUtil;
        public int32 dx;
        public int32 dy;

        public void jfields_AnimationDamageFloaters()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(AllBinaryLayer layerInterface, IndexedAnimation[] animationInterfaceArray, int32 dx, int32 dy)
        {
            this.jfields_AnimationDamageFloaters();
        this.animationInterfaceArray = animationInterfaceArray;
        for (int32 index = ((int32)this.animationInterfaceArray.Count) - 1; index >= 0; index--)
        {
            this.animationInterfaceArray[index].setFrame(this.animationInterfaceArray[index].getSize() - 1);
        }
        this.layerInterface = layerInterface;
        this.circularIndexUtil = CircularIndexUtil.createInstance(((int32)this.animationInterfaceArray.Count));
        this.dx = dx;
        this.dy = dy;
        }
    

        public override void add(int32 damage)
        {
        int32 i = this.circularIndexUtil.getIndex();
        this.animationInterfaceArray[i].setFrame(0);
        this.circularIndexUtil.next();
        }
    

        public override void paint(Graphics graphics)
        {
        {
            ViewPositionBase viewPosition = this.layerInterface.getViewPosition();
            int32 x = viewPosition.getX();
            int32 y = viewPosition.getY();
            for (int32 index = 0; index < ((int32)this.animationInterfaceArray.Count); index++)
            {
                IndexedAnimation animationInterface = this.animationInterfaceArray[index];
                if (animationInterface.getFrame() < (animationInterface.getAnimationSize() - 1))
                {
                    int32 delta = animationInterface.getFrame() * 20;
                    animationInterface.paintXY(graphics, x + this.dx, (y - delta) + this.dy);
                    animationInterface.nextFrame();
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            CanvasStrings canvasStrings = CanvasStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, canvasStrings.PAINT, e);
        }
        }
    }
}

