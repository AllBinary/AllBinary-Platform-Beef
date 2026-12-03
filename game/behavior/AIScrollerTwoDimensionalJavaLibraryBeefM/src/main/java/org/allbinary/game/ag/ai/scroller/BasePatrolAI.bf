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

    public class BasePatrolAI : BasicAI
    {
        public Object maxDistance;
        public int32 currentDistance;
        public int32 xTotalDistance;
        public int32 lastKeyDirection;
        public int32 keyDirection;
        public static Object MAX_DISTANCE;
        public static Object DIRECTION_ARRAY;
        public static Object FIRING_DISTANCE;
        public static Object SPEED;

        static this()
        {
            BasePatrolAI.MAX_DISTANCE = SmallIntegerSingletonFactory.getInstance().getAt(2);
            BasePatrolAI.DIRECTION_ARRAY = SmallIntegerSingletonFactory.getInstance().getAt(3);
            BasePatrolAI.FIRING_DISTANCE = SmallIntegerSingletonFactory.getInstance().getAt(4);
            BasePatrolAI.SPEED = SmallIntegerSingletonFactory.getInstance().getAt(5);
        }

        public void jfields_BasePatrolAI()
        {
            this.lastKeyDirection = Canvas.RIGHT;
            this.keyDirection = Canvas.RIGHT;
        }
    

        public this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(ownerLayerInterface, gameInput)
        {
            this.jfields_BasePatrolAI();
        
        this.maxDistance = ((Object)(hashtable.get(BasePatrolAI.MAX_DISTANCE)));
        this.currentDistance = JR.intValue(this.maxDistance);
        }
    

        public virtual void update()
        {
        this.updateTotalDistance();
        this.changeDirectionIfReachedPacingAreaMax();
        }
    

        public void updateTotalDistance()
        {
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = ((VelocityInterfaceCompositeInterface)(Object)(this.getOwnerLayerInterface()));
        BasicVelocityProperties velocityProperties = velocityInterfaceCompositeInterface.getVelocityProperties();
        this.xTotalDistance += velocityProperties.getVelocityXBasicDecimalP().getScaled();
        }
    

        public void changeDirectionIfReachedPacingAreaMax()
        {
        MathUtil mathUtil = MathUtil.getInstance();
        int32 totalDistance = mathUtil.abs(this.xTotalDistance);
        if (totalDistance > this.currentDistance)
        {
            this.nextDirection();
        }
        }
    

        public virtual void nextDirection()
        {
        if (this.lastKeyDirection == Canvas.LEFT)
        {
            this.keyDirection = Canvas.RIGHT;
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
        }
        else if (this.lastKeyDirection == Canvas.RIGHT)
        {
            this.keyDirection = Canvas.LEFT;
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
        }
        }
    

        public virtual void disable()
        {
        }
    }
}

