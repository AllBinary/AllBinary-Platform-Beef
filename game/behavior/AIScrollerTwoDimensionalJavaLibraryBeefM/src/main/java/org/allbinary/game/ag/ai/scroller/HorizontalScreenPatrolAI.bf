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

    public class HorizontalScreenPatrolAI : BasicAI
    {
        public int32 keyDirection;
        public DisplayInfoSingleton displayInfoSingleton;
        public int32 firingX;
        public int32 firedIndex;
        public int32 MAX_FIRE;
        public TimeDelayHelper timeDelayHelper;
        public PlayerQueue secondaryPlayerQueue;
        public Sound sound;
        public static Object SOUND;

        static this()
        {
            HorizontalScreenPatrolAI.SOUND = SmallIntegerSingletonFactory.getInstance().getAt(433);
        }

        public void jfields_HorizontalScreenPatrolAI()
        {
            this.keyDirection = Canvas.LEFT;
            this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
            this.firingX = this.displayInfoSingleton.getLastHalfWidth();
            this.firedIndex = 0;
            this.MAX_FIRE = 28;
            this.timeDelayHelper = new TimeDelayHelper(240);
            this.secondaryPlayerQueue = SecondaryPlayerQueueFactory.getInstance();
        }
    

        public this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(ownerLayerInterface, gameInput)
        {
            this.jfields_HorizontalScreenPatrolAI();
        
        this.sound = ((Sound)(Object)(hashtable.get(HorizontalScreenPatrolAI.SOUND)));
        if (this.sound == null)
        {
            { JR.Throw(new JException("No Sound Provided!!")); return; }
        }
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        base.processKeyAI(this.keyDirection);
        if (this.timeDelayHelper.isTimeTNT())
        {
            AllBinaryLayer layerInterface = this.getOwnerLayerInterface();
            int32 currentOwnerLayerX = layerInterface.getXP();
            if (currentOwnerLayerX < (-((layerInterface.getWidth()))))
            {
                int32 y = MyRandomFactory.getInstance().getAbsoluteNextIntAllowZero(50);
                layerInterface.setPosition((this.displayInfoSingleton.getLastWidth() + layerInterface.getWidth()) + 50, y, layerInterface.getZP());
                this.firedIndex = 0;
                this.firingX = this.displayInfoSingleton.getLastHalfWidth() + MyRandomFactory.getInstance().getNextInt(this.displayInfoSingleton.getLastHalfWidth());
                this.secondaryPlayerQueue.add(this.sound);
            }
            if ((currentOwnerLayerX < this.firingX) && (currentOwnerLayerX > (-((layerInterface.getWidth())))))
            {
                base.processKeyAI(Canvas.KEY_NUM1);
                AllBinaryGameLayerManager gameLayerManager = ((AllBinaryGameLayerManager)(Object)(allBinaryLayerManager));
                int32 FIRE = (gameLayerManager.getGameInfo().getCurrentLevel() + 12) >> 2;
                if (FIRE > this.MAX_FIRE)
                {
                    FIRE = this.MAX_FIRE;
                }
                if (this.firedIndex > FIRE)
                {
                    this.firedIndex = 0;
                    this.firingX = JInteger.MIN_VALUE;
                }
                this.firedIndex++;
            }
        }
        }
    

        public virtual void nextDirection()
        {
        }
    }
}

