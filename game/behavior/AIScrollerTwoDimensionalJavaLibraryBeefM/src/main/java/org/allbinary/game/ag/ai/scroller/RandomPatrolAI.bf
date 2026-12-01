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

    public class RandomPatrolAI : BasePatrolAI
    {
        public bool changedDirection;

        public void jfields_RandomPatrolAI()
        {
            this.changedDirection = true;
        }
    

        public this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(hashtable, ownerLayerInterface, gameInput)
        {
            this.jfields_RandomPatrolAI();
        
        this.updateRandomDistance();
        }
    

        public void updateRandomDistance()
        {
        this.currentDistance = MyRandomFactory.getInstance().getAbsoluteNextInt(this.maxDistance.intValue());
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        base.update();
        base.processKeyAI(this.keyDirection);
        if (this.changedDirection)
        {
            base.processKeyAI(Canvas.KEY_NUM1);
            this.updateRandomDistance();
            this.changedDirection = false;
        }
        }
    

        public override void nextDirection()
        {
        base.nextDirection();
        this.changedDirection = true;
        }
    }
}

