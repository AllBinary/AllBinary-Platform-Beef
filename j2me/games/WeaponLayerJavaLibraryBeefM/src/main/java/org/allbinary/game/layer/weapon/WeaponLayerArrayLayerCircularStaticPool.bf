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

    public class WeaponLayerArrayLayerCircularStaticPool
    {
        public int32 MAX;
        public CircularIndexUtil circularIndexUtil;
        public WeaponLayer[][] WEAPONLAYER_ARRAY;
        public WeaponLayer[][] TWO_WEAPONLAYER_ARRAY;
        public WeaponLayer[][] THREE_WEAPONLAYER_ARRAY;
        public static WeaponLayerArrayLayerCircularStaticPool instance;

        static this()
        {
            WeaponLayerArrayLayerCircularStaticPool.instance = new WeaponLayerArrayLayerCircularStaticPool();
        }

        public this()
        {
            this.jfields_WeaponLayerArrayLayerCircularStaticPool();
        }

        public void jfields_WeaponLayerArrayLayerCircularStaticPool()
        {
            this.MAX = 5;
            this.circularIndexUtil = CircularIndexUtil.createInstance(this.MAX);
            this.WEAPONLAYER_ARRAY = new WeaponLayer[this.MAX * 2][];
            this.TWO_WEAPONLAYER_ARRAY = new WeaponLayer[this.MAX][];
            this.THREE_WEAPONLAYER_ARRAY = new WeaponLayer[this.MAX][];
        }
    

        public static WeaponLayerArrayLayerCircularStaticPool getInstance()
        {
        return WeaponLayerArrayLayerCircularStaticPool.instance;
        }
    

        public virtual void init()
        {
        for (int32 index = 0; index < this.MAX; index++)
        {
            this.WEAPONLAYER_ARRAY[index] = new WeaponLayer[1];
            this.TWO_WEAPONLAYER_ARRAY[index] = new WeaponLayer[2];
            this.THREE_WEAPONLAYER_ARRAY[index] = new WeaponLayer[3];
        }
        this.WEAPONLAYER_ARRAY = this.WEAPONLAYER_ARRAY;
        this.TWO_WEAPONLAYER_ARRAY = this.TWO_WEAPONLAYER_ARRAY;
        this.THREE_WEAPONLAYER_ARRAY = this.THREE_WEAPONLAYER_ARRAY;
        }
    

        public WeaponLayer[][] getWeaponLayerArrays(int32 size)
        {
        if (size == 1)
        {
            return this.WEAPONLAYER_ARRAY;
        }
        else if (size == 2)
        {
            return this.TWO_WEAPONLAYER_ARRAY;
        }
        else if (size == 3)
        {
            return this.THREE_WEAPONLAYER_ARRAY;
        }
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual WeaponLayer[] getInstanceArray(int32 size)
        {
        WeaponLayer[] weaponLayerArray = this.getWeaponLayerArrays(size)[this.circularIndexUtil.getIndex()];
        this.circularIndexUtil.next();
        return weaponLayerArray;
        }
    }
}

