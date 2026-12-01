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

    public class HealLayer : AllBinaryLayer, HealthVisitorInterface
    {
    

        public this() : base(StringUtil.getInstance().EMPTY_STRING, new Rectangle(PointFactory.getInstance().ZERO_ZERO, 0, 0), ViewPosition.getInstanceD())
        {
        
        }
    

        public override void paint(Graphics graphics)
        {
        }
    

        public virtual void visit(HealthInterface healthInterface)
        {
        if (healthInterface.isAlive())
        {
            healthInterface.healMax();
        }
        else
        {
            this.logUtil.putF("Heal attempt on dead: Does not currently occur", this, "visit");
        }
        }
    }
}

