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

    public class ChangedGameFeatureListener : BaseChangedGameFeatureListener
    {
        public static ChangedGameFeatureListener gameFeatureListener;

        static this()
        {
            ChangedGameFeatureListener.gameFeatureListener = new ChangedGameFeatureListener();
        }

        public this()
        {
        }
    

        public static ChangedGameFeatureListener getInstance()
        {
        return ChangedGameFeatureListener.gameFeatureListener;
        }
    

        public virtual bool isChangedGameConfiguration(GameConfiguration gameConfiguration)
        {
        return this.list.contains(gameConfiguration);
        }
    }
}

