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

    public class GameConfigurationSingleton
    {
        public BasicArrayList list;
        public ABHashtable hashtable;
        public static GameConfigurationSingleton SINGLETON;

        static this()
        {
            GameConfigurationSingleton.SINGLETON = new GameConfigurationSingleton();
        }
    

        public static GameConfigurationSingleton getInstance()
        {
        return GameConfigurationSingleton.SINGLETON;
        }
    

        public this()
        {
        this.list = new BasicArrayListD();
        this.hashtable = StdUtil.getInstance().createHashtable();
        }
    

        public virtual GameConfiguration getInstanceByName(String name)
        {
        return ((GameConfiguration)(Object)(this.hashtable.get(name)));
        }
    

        public virtual BasicArrayList getOptionsBasicArrayList()
        {
        return this.list;
        }
    

        public virtual void add(GameConfiguration gameConfiguration)
        {
        this.list.add(gameConfiguration);
        }
    

        public virtual ABHashtable getHashtable()
        {
        return this.hashtable;
        }
    }
}

