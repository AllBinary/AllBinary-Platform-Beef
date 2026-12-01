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

    public class MultiKeyPressesAI : KeyPressesAI
    {
        public TimeDelayHelper toggleTimeHelper;
        public GameTickTimeDelayHelper gameTickTimeDelayHelper;

        public void jfields_MultiKeyPressesAI()
        {
            this.toggleTimeHelper = new TimeDelayHelper(600);
            this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        }
    

        public this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(hashtable, ownerLayerInterface, gameInput)
        {
            this.jfields_MultiKeyPressesAI();
        
        this.update();
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        }
    

        public void update()
        {
        GameInput gameInput = this.getGameInput();
        Object[] keys = this.keys;
        int32 size = ((int32)keys.Count);
        if (this.isOn())
        {
            for (int32 index = 0; index < size; index++)
            {
                int32 key = keys[index].intValue();
                if (key != (-1))
                {
                    gameInput.add(this.gameKeyEventFactory.getInstanceForKey(this, key));
                }
            }
        }
        else
        {
            for (int32 index = 0; index < size; index++)
            {
                int32 key = keys[index].intValue();
                if (key != (-1))
                {
                    gameInput.addForRemoval(this.gameKeyEventFactory.getInstanceForKey(this, key));
                }
            }
        }
        }
    

        public override void toggle()
        {
        if (this.toggleTimeHelper.isTime(this.gameTickTimeDelayHelper.startTime))
        {
            base.toggle();
            this.update();
        }
        }
    

        public override void disable()
        {
        if (this.toggleTimeHelper.isTime(this.gameTickTimeDelayHelper.startTime))
        {
            base.disable();
            this.update();
        }
        }
    

        public override void enable()
        {
        if (this.toggleTimeHelper.isTime(this.gameTickTimeDelayHelper.startTime))
        {
            base.enable();
            this.update();
        }
        }
    }
}

