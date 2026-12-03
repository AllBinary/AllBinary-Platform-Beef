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

    public class PacePatrolAI : BasePatrolAI, TrackingEventListenerInterface
    {
        public BasicArrayList trackingList;
        public int32 firingDistance;
        public bool isFollowLimitedByTerrain;

        public void jfields_PacePatrolAI()
        {
            this.isFollowLimitedByTerrain = false;
        }
    

        public this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(hashtable, ownerLayerInterface, gameInput)
        {
            this.jfields_PacePatrolAI();
        
        TrackingEventHandler.getInstance().addListenerInterface(this);
        this.trackingList = new BasicArrayListD();
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        this.update();
        Direction direction = this.setFiringDirectionForTargetIfInRange();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (JR.same(direction, directionFactory.LEFT))
        {
            if ((this.lastKeyDirection != this.keyDirection) || (!(this.isFollowLimitedByTerrain)))
            {
                base.processKeyAI(Canvas.LEFT);
            }
            this.keyDirection = Canvas.LEFT;
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
            base.processKeyAI(Canvas.KEY_NUM1);
        }
        else if (JR.same(direction, directionFactory.RIGHT))
        {
            if ((this.lastKeyDirection != this.keyDirection) || (!(this.isFollowLimitedByTerrain)))
            {
                base.processKeyAI(Canvas.RIGHT);
            }
            this.keyDirection = Canvas.RIGHT;
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
            base.processKeyAI(Canvas.KEY_NUM1);
        }
        else
        {
            base.processKeyAI(this.keyDirection);
        }
        }
    

        public Direction setFiringDirectionForTargetIfInRange()
        {
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        Direction direction = directionFactory.NOT_BORDERED_WITH;
        TrackingEvent lastTrackingEvent = null;
        LayerInterface lastTrackingLayerInterface = null;
        DirectionCompositeInterface directionCompositeInterface = null;
        int32 size = this.trackingList.size();
        for (int32 index = 0; index < size; index++)
        {
            lastTrackingEvent = ((TrackingEvent)(Object)(this.trackingList.get(0)));
            lastTrackingLayerInterface = lastTrackingEvent.getLayerInterface();
            int32 x = lastTrackingLayerInterface.getXP();
            int32 y = lastTrackingLayerInterface.getYP();
            int32 yDistance = (ownerLayerInterface.getYP() - y) - ownerLayerInterface.getHeight();
            int32 xDistance = (ownerLayerInterface.getXP() - x) - ownerLayerInterface.getWidth();
            int32 absXDistance = JMath.abs(xDistance);
            int32 absYDistance = JMath.abs(yDistance);
            if (absYDistance <= 100)
            {
                if (absXDistance < (this.getFiringDistance() / 2))
                {
                    directionCompositeInterface = ((DirectionCompositeInterface)(Object)(this.getOwnerLayerInterface()));
                    if ((xDistance < 0) && (JR.same(directionCompositeInterface.getDirection(), directionFactory.RIGHT)))
                    {
                        direction = directionFactory.RIGHT;
                    }
                    else if ((xDistance > 0) && (JR.same(directionCompositeInterface.getDirection(), directionFactory.LEFT)))
                    {
                        direction = directionFactory.LEFT;
                    }
                }
            }
        }
        return direction;
        }
    

        public override void disable()
        {
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onMovement(TrackingEvent trackingEvent)
        {
        this.trackingList.clear();
        this.trackingList.add(trackingEvent);
        }
    

        public virtual int32 getFiringDistance()
        {
        return this.firingDistance;
        }
    

        public virtual void setFiringDistance(int32 firingDistance)
        {
        this.firingDistance = firingDistance;
        }
    }
}

