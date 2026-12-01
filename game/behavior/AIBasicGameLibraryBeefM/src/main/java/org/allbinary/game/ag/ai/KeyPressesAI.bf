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

    public class KeyPressesAI : BasicAI
    {
        public bool on;
        public Object[] keys;

        public void jfields_KeyPressesAI()
        {
            this.on = true;
        }
    

        public this(ABHashtable hashtable, AllBinaryLayer ownerLayerInterface, GameInput gameInput) : base(ownerLayerInterface, gameInput)
        {
            this.jfields_KeyPressesAI();
        
        this.keys = new Object[hashtable.size()];
        Object[] objectArray = HashtableUtil.getInstance().getKeysAsArray(hashtable);
        int32 size = ((int32)objectArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            this.keys[index] = ((Object)(hashtable.get(((Object)(objectArray[index])))));
        }
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        if (this.on)
        {
            for (int32 index = 0; index < ((int32)this.keys.Count); index++)
            {
                base.processKeyAI(this.keys[index].intValue());
            }
        }
        }
    

        public virtual void toggle()
        {
        if (this.isOn())
        {
            this.setOn(false);
        }
        else
        {
            this.setOn(true);
        }
        }
    

        public virtual void disable()
        {
        this.setOn(false);
        }
    

        public virtual void enable()
        {
        this.setOn(true);
        }
    

        public void setOn(bool on)
        {
        this.on = on;
        }
    

        public virtual bool isOn()
        {
        return this.on;
        }
    }
}

