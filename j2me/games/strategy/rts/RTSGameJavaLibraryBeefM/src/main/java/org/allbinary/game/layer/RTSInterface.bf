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

    public interface RTSInterface
    {
        bool isSelfUpgradeable();
        bool isCompleted();
        int32 getPercentComplete();
        int32 getLevel();
        int32 getMaxLevel();
        int32 getCost();
        void downgrade();
        int32 getDowngradeCost();
        bool isDowngradeable();
        int32 getUpgradeCost();
        bool isUpgradeable();
        void upgrade();
    }
}

