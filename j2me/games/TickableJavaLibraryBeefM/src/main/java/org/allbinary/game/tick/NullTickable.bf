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

    public class NullTickable : TickableInterface
    {
        public String NAME;
        public static NullTickable SINGLETON;

        static this()
        {
            NullTickable.SINGLETON = new NullTickable();
        }

        public this()
        {
            this.jfields_NullTickable();
        }

        public void jfields_NullTickable()
        {
            this.NAME = "NulLTickable";
        }
    

        public static NullTickable getInstance()
        {
        return NullTickable.SINGLETON;
        }
    

        public virtual void processTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        }
    

        public virtual String getName()
        {
        return this.NAME;
        }
    }
}

