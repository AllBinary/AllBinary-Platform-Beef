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

    public class DiveAndDirectionalTrackingAI : BasicAI, TrackingEventListenerInterface, DestroyedEventListenerInterface
    {
        public MathUtil mathUtil;
        public DirectionFactory directionFactory;
        public GameTickTimeDelayHelper gameTickTimeDelayHelper;
        public TimeDelayHelper timeDelayHelper;
        public BasicArrayList list;
        public DirectionalInterface directionalInterface;
        public BasicVelocityProperties velocityInterface;
        public int32[] directionToKeyMap;
        public bool initialDropped;
        public bool diveP;
        public Direction directionOfTarget;
        public int32 MIN_DISTANCE;
        public AllBinaryLayer lastTrackingLayerInterface;
        public ArtificialIntelligenceInterface artificialIntelligenceInterface;
        public Visitor aiVistor;
        public Direction lastDirection;

        public void jfields_DiveAndDirectionalTrackingAI()
        {
            this.mathUtil = MathUtil.getInstance();
            this.directionFactory = DirectionFactory.getInstance();
            this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
            this.timeDelayHelper = new TimeDelayHelper(500);
            this.list = new BasicArrayListD();
            this.directionToKeyMap = new int32[] (Canvas.LEFT, Canvas.DOWN, Canvas.UP, Canvas.RIGHT);
            this.directionOfTarget = Direction.getInstance(0);
            this.MIN_DISTANCE = 40;
            this.lastTrackingLayerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER;
            this.lastDirection = DirectionFactory.getInstance().NO_DIRECTION;
        }
    

        public this(AllBinaryLayer ownerLayerInterface, ArtificialIntelligenceInterface artificialIntelligenceInterface, GameInput gameInput, Visitor visitor) : base(ownerLayerInterface, gameInput)
        {
            this.jfields_DiveAndDirectionalTrackingAI();
        
        this.aiVistor = visitor;
        this.artificialIntelligenceInterface = artificialIntelligenceInterface;
        DirectionalCompositeInterface directionalCompositeInterface = ((DirectionalCompositeInterface)(Object)(this.getOwnerLayerInterface()));
        this.directionalInterface = directionalCompositeInterface.getDirectionalInterface();
        VelocityInterfaceCompositeInterface velocityInterfaceCompositeInterface = ((VelocityInterfaceCompositeInterface)(Object)(this.getOwnerLayerInterface()));
        this.velocityInterface = velocityInterfaceCompositeInterface.getVelocityProperties();
        DestroyedEventHandler.getInstance().addListenerInterface(this);
        this.init();
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        if (this.isBeyondTarget())
        {
            this.init();
            this.velocityInterface.zero();
        }
        if (!(this.diveP))
        {
            this.target(allBinaryLayerManager);
        }
        else
        {
            this.dive();
            this.attack();
        }
        this.list.clear();
        }
    

        public void init()
        {
        this.diveP = false;
        this.directionOfTarget = DirectionFactory.getInstance().NOT_BORDERED_WITH;
        TrackingEventHandler.getInstance().addListenerInterface(this);
        }
    

        public void target(AllBinaryLayerManager allBinaryLayerManager)
        {
        if (this.list.size() == 0)
        {
            return;
        }
        TrackingEvent lastTrackingEvent = ((TrackingEvent)(Object)(this.list.removeAt(0)));
        this.lastTrackingLayerInterface = lastTrackingEvent.getLayerInterface();
        AllBinaryLayer layerInterface = this.lastTrackingLayerInterface;
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        Group[] groupArray = layerInterface.getGroupInterface();
        Group[] ownerGroupArray = ownerLayerInterface.getGroupInterface();
        if (JR.same(groupArray, ownerGroupArray))
        {
            return;
        }
        int32 x = this.lastTrackingLayerInterface.getXP();
        int32 y = this.lastTrackingLayerInterface.getYP();
        int32 yDistance = (ownerLayerInterface.getYP() - y) - ownerLayerInterface.getHeight();
        int32 xDistance = (ownerLayerInterface.getXP() - x) - ownerLayerInterface.getWidth();
        DirectionFactory directionFactory = DirectionFactory.getInstance();
        if (this.mathUtil.abs(yDistance) > this.mathUtil.abs(xDistance))
        {
            if (yDistance > this.MIN_DISTANCE)
            {
                this.directionOfTarget = directionFactory.UP;
            }
            else if (yDistance < (-((this.MIN_DISTANCE))))
            {
                this.directionOfTarget = directionFactory.DOWN;
            }
        }
        else
        {
            if (xDistance > this.MIN_DISTANCE)
            {
                this.directionOfTarget = directionFactory.LEFT;
            }
            else if (xDistance < (-((this.MIN_DISTANCE))))
            {
                this.directionOfTarget = directionFactory.RIGHT;
            }
        }
        if ((!(this.initialDropped)) && (!JR.same(this.directionOfTarget, directionFactory.NOT_BORDERED_WITH)))
        {
            this.drop();
        }
        if (this.initialDropped)
        {
            if ((JR.same(this.directionOfTarget, directionFactory.UP)) || (JR.same(this.directionOfTarget, directionFactory.DOWN)))
            {
                this.verticalTargeting(x);
            }
            else if ((JR.same(this.directionOfTarget, directionFactory.LEFT)) || (JR.same(this.directionOfTarget, directionFactory.RIGHT)))
            {
                this.horizontalTargeting(y);
            }
            else
            {
                this.artificialIntelligenceInterface.processAI(allBinaryLayerManager);
            }
        }
        }
    

        public void verticalTargeting(int32 x)
        {
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        if (ownerLayerInterface.getXP() < x)
        {
            this.moveRight();
        }
        if (ownerLayerInterface.getXP() > x)
        {
            this.moveLeft();
        }
        if ((ownerLayerInterface.getXP() > (x - 3)) && (ownerLayerInterface.getXP() < (x + 3)))
        {
            this.setDive();
        }
        }
    

        public void horizontalTargeting(int32 y)
        {
        AllBinaryLayer ownerLayerInterface = this.getOwnerLayerInterface();
        if (ownerLayerInterface.getYP() < y)
        {
            this.moveDown();
        }
        if (ownerLayerInterface.getYP() > y)
        {
            this.moveUp();
        }
        if ((ownerLayerInterface.getYP() > (y - 3)) && (ownerLayerInterface.getYP() < (y + 3)))
        {
            this.setDive();
        }
        }
    

        public void setDive()
        {
        this.diveP = true;
        this.velocityInterface.zero();
        TrackingEventHandler.getInstance().removeListener(this);
        }
    

        public void moveRight()
        {
        this.setLastDirection(this.directionFactory.RIGHT);
        this.directionalInterface.setFrameByDirection(this.lastDirection);
        this.aiVistor.visit(this);
        }
    

        public void moveLeft()
        {
        this.setLastDirection(this.directionFactory.LEFT);
        this.directionalInterface.setFrameByDirection(this.lastDirection);
        this.aiVistor.visit(this);
        }
    

        public void moveDown()
        {
        this.setLastDirection(this.directionFactory.DOWN);
        this.directionalInterface.setFrameByDirection(this.lastDirection);
        this.aiVistor.visit(this);
        }
    

        public void moveUp()
        {
        this.setLastDirection(this.directionFactory.UP);
        this.directionalInterface.setFrameByDirection(this.lastDirection);
        this.aiVistor.visit(this);
        }
    

        public void dive()
        {
        this.directionalInterface.setFrameByDirection(this.directionOfTarget);
        this.aiVistor.visit(this);
        }
    

        public void attack()
        {
        base.processKeyAI(Canvas.KEY_NUM1);
        }
    

        public void drop()
        {
        if (this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime))
        {
            this.initialDropped = true;
            this.aiVistor.visit(this);
        }
        }
    

        public bool isBeyondTarget()
        {
        if (JR.same(this.directionOfTarget, this.directionFactory.DOWN))
        {
            if (this.getOwnerLayerInterface().getYP() > (this.lastTrackingLayerInterface.getYP() + this.MIN_DISTANCE))
            {
                return true;
            }
            else
            {
                return false;
            }
        }
        else if (JR.same(this.directionOfTarget, this.directionFactory.UP))
        {
            if (this.getOwnerLayerInterface().getYP() < (this.lastTrackingLayerInterface.getYP() + this.MIN_DISTANCE))
            {
                return true;
            }
            else
            {
                return false;
            }
        }
        else if (JR.same(this.directionOfTarget, this.directionFactory.RIGHT))
        {
            if (this.getOwnerLayerInterface().getXP() > (this.lastTrackingLayerInterface.getXP() + this.MIN_DISTANCE))
            {
                return true;
            }
            else
            {
                return false;
            }
        }
        else if (JR.same(this.directionOfTarget, this.directionFactory.LEFT))
        {
            if (this.getOwnerLayerInterface().getXP() < (this.lastTrackingLayerInterface.getXP() + this.MIN_DISTANCE))
            {
                return true;
            }
            else
            {
                return false;
            }
        }
        else
        {
            return false;
        }
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void onMovement(TrackingEvent trackingEvent)
        {
        this.list.add(trackingEvent);
        }
    

        public virtual void onDestroyed(DestroyedEvent destroyedEvent)
        {
        if (JR.same(this.getOwnerLayerInterface(), destroyedEvent.getLayerInterface()))
        {
            TrackingEventHandler.getInstance().removeListener(this);
            DestroyedEventHandler.getInstance().removeListener(this);
        }
        }
    

        public virtual void setLastDirection(Direction lastDirection)
        {
        this.lastDirection = lastDirection;
        int32 value = this.getLastDirection().getValue();
        if (value < 4)
        {
            base.setLastKey(this.directionToKeyMap[value]);
        }
        }
    

        public override void setLastKey(int32 lastKey)
        {
        base.setLastKey(lastKey);
        if (this.getLastKey() == Canvas.LEFT)
        {
            this.lastDirection = DirectionFactory.getInstance().LEFT;
        }
        else if (this.getLastKey() == Canvas.DOWN)
        {
            this.lastDirection = DirectionFactory.getInstance().DOWN;
        }
        else if (this.getLastKey() == Canvas.UP)
        {
            this.lastDirection = DirectionFactory.getInstance().UP;
        }
        else if (this.getLastKey() == Canvas.RIGHT)
        {
            this.lastDirection = DirectionFactory.getInstance().RIGHT;
        }
        }
    

        public virtual Direction getLastDirection()
        {
        return this.lastDirection;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(base.toString());
        stringBuffer.append_(" LastDirection: ");
        stringBuffer.append_(StringUtil.getInstance().toString(this.getLastDirection()));
        return JR.toString(stringBuffer);
        }
    }
}

