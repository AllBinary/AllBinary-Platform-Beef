// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class RTSLayerUtil
    {
        public LogUtil logUtil;
        public GroupCommonFactory groupCommonFactory;
        public int64 MAX_RELOAD_TIME;
        public static RTSLayerUtil instance;

        static this()
        {
            RTSLayerUtil.instance = new RTSLayerUtil();
        }

        public this()
        {
            this.jfields_RTSLayerUtil();
        }

        public void jfields_RTSLayerUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.groupCommonFactory = GroupCommonFactory.getInstance();
            this.MAX_RELOAD_TIME = (((int64)(JInteger.MAX_VALUE))) / 100000;
        }
    

        public static RTSLayerUtil getInstance()
        {
        return RTSLayerUtil.instance;
        }
    

        public WeaponProperties createWeaponProperties(WeaponProperties weaponProperties, int32 currentLevel, int32 lastLevel)
        {
        int64 reloadTime = weaponProperties.getReloadTime();
        if (lastLevel > currentLevel)
        {
            reloadTime = reloadTime + 50;
        }
        else if (lastLevel < currentLevel)
        {
            reloadTime = reloadTime - 50;
        }
        WeaponProperties newWeaponProperties = new WeaponProperties(reloadTime, weaponProperties.getTargetingTime(), weaponProperties.getSpeed().getUnscaled(), (weaponProperties.getDamage() / lastLevel) * currentLevel, weaponProperties.getDissipation());
        return newWeaponProperties;
        }
    

        public virtual void downgrade(RTSLayer rtsLayer)
        {
        rtsLayer.setLevel(rtsLayer.getLevel() - 1);
        PartInterface[] partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int32 size = ((int32)partInterfaceArray.Count);
        BasicWeaponPart partInterface = null;
        for (int32 index = size; (--index) >= 0; )
        {
            partInterface = ((BasicWeaponPart)(Object)(partInterfaceArray[index]));
            partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), rtsLayer.getLevel() + 1));
        }
        rtsLayer.select();
        }
    

        public virtual void upgrade(RTSLayer rtsLayer)
        {
        rtsLayer.setLevel(rtsLayer.getLevel() + 1);
        PartInterface[] partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int32 size = ((int32)partInterfaceArray.Count);
        BasicWeaponPart partInterface = null;
        for (int32 index = size; (--index) >= 0; )
        {
            partInterface = ((BasicWeaponPart)(Object)(partInterfaceArray[index]));
            partInterface.setWeaponProperties(this.createWeaponProperties(partInterface.getWeaponProperties(), rtsLayer.getLevel(), rtsLayer.getLevel() - 1));
        }
        rtsLayer.select();
        }
    

        public virtual int64 getCostExponential(int64 cost)
        {
        return (((cost * cost) * cost) / (cost * 1000));
        }
    

        public int32 getWeaponPropertiesCost(WeaponProperties weaponProperties)
        {
        int64 cost = ((weaponProperties.getDamage() + weaponProperties.getRange()) + ((this.MAX_RELOAD_TIME / weaponProperties.getReloadTime()) >> 1));
        cost = this.getCostExponential(cost);
        return ((int32)(cost));
        }
    

        public virtual int32 getCost(RTSLayer rtsLayer)
        {
        int32 total = 0;
        PartInterface[] partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int32 size = ((int32)partInterfaceArray.Count);
        BasicWeaponPart partInterface = null;
        WeaponProperties weaponProperties = null;
        for (int32 index = size - 1; index >= 0; index--)
        {
            partInterface = ((BasicWeaponPart)(Object)(partInterfaceArray[index]));
            weaponProperties = partInterface.getWeaponProperties();
            total += this.getWeaponPropertiesCost(weaponProperties);
        }
        return total;
        }
    

        public virtual int32 getDowngradeCost(RTSLayer rtsLayer)
        {
        PartInterface[] partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int32 size = ((int32)partInterfaceArray.Count);
        int32 downgradeCost = 0;
        BasicWeaponPart partInterface = null;
        WeaponProperties weaponProperties = null;
        int32 downgradeWeaponCost = 0;
        int32 currentWeaponCost = 0;
        for (int32 index = size - 1; index >= 0; index--)
        {
            partInterface = ((BasicWeaponPart)(Object)(partInterfaceArray[index]));
            weaponProperties = partInterface.getWeaponProperties();
            downgradeWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, rtsLayer.getLevel() - 1, rtsLayer.getLevel()));
            currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties);
            downgradeCost += (currentWeaponCost - downgradeWeaponCost);
        }
        downgradeCost = (downgradeCost * 9) / 10;
        this.logUtil.putF(JR.toString(new StringMaker().append_("Total Cost: ").appendint(downgradeCost)), this, "getDowngradeCost");
        return downgradeCost;
        }
    

        public virtual int32 getUpgradeCost(RTSLayer rtsLayer)
        {
        int32 upgradeCost = 0;
        PartInterface[] partInterfaceArray = rtsLayer.getPartInterfaceArray();
        int32 size = ((int32)partInterfaceArray.Count);
        BasicWeaponPart partInterface = null;
        WeaponProperties weaponProperties = null;
        int32 upgradedWeaponCost = 0;
        int32 currentWeaponCost = 0;
        for (int32 index = size - 1; index >= 0; index--)
        {
            partInterface = ((BasicWeaponPart)(Object)(partInterfaceArray[index]));
            weaponProperties = partInterface.getWeaponProperties();
            upgradedWeaponCost = this.getWeaponPropertiesCost(this.createWeaponProperties(weaponProperties, rtsLayer.getLevel() + 1, rtsLayer.getLevel()));
            currentWeaponCost = this.getWeaponPropertiesCost(weaponProperties);
            upgradeCost += (upgradedWeaponCost - currentWeaponCost);
        }
        this.logUtil.putF(JR.toString(new StringMaker().append_("Total Cost: ").appendint(upgradeCost)), this, "getUpgradeCost");
        return upgradeCost;
        }
    

        public void destroyAndClear(BasicArrayList list)
        {
        RTSLayer rtsLayer = null;
        for (int32 index = list.size() - 1; index >= 0; index--)
        {
            rtsLayer = ((RTSLayer)(Object)(list.get(index)));
            rtsLayer.setDestroyed(true);
        }
        list.clear();
        }
    

        public ABHashtable createFakeRTSLayerHashtable(BaseRaceTrackGeographicMap baseRaceTrackGeographicMap)
        {
        ABHashtable hashtable = StdUtil.getInstance().createHashtable();
        FakeLayerManager layerManager = new FakeLayerManager(GameInfo.NONE);
        layerManager.setGeographicMapInterface(new BasicGeographicMap[] (baseRaceTrackGeographicMap));
        hashtable.put(AllBinaryGameLayerManager.ID, layerManager);
        hashtable.put(DirectionFactory.getInstance().NAME, DirectionFactory.getInstance().LEFT);
        hashtable.put(this.groupCommonFactory.ID, BasicGroupFactory.getInstance().NONE_ARRAY);
        return hashtable;
        }
    }
}

