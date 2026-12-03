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

    public class TimedFireAI : BasicAI
    {
        public TimeDelayHelper maxFireDelayTimeHelper;
        public int32 delay;
        public static Object TIME;

        static this()
        {
            TimedFireAI.TIME = SmallIntegerSingletonFactory.getInstance().getAt(1);
        }

        public void jfields_TimedFireAI()
        {
            this.maxFireDelayTimeHelper = new TimeDelayHelper(0);
        }
    

        public this(int32 delay, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(ownerLayerInterface, gameInput)
        {
            this.jfields_TimedFireAI();
        
        this.delay = delay;
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        TimeFiredInterface timeFiredInterface = ((TimeFiredInterface)(Object)(this.getOwnerLayerInterface()));
        if (this.maxFireDelayTimeHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime) && ((timeFiredInterface.getLastFireTime() + this.maxFireDelayTimeHelper.delay) < this.maxFireDelayTimeHelper.getStartTime()))
        {
            base.processKeyAI(Canvas.KEY_NUM1);
            this.maxFireDelayTimeHelper.delay = this.delay;
        }
        }
    }
}

