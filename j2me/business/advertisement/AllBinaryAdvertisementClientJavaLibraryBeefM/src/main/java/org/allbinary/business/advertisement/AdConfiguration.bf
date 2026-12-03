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

    public class AdConfiguration
    {
        public String INNERACTIVE;
        public String LEADBOLT;
        public String ADMOB;
    

        public this(Object[] advertIdArray)
        {
        this.INNERACTIVE = ((String)(Object)(advertIdArray[0]));
        this.ADMOB = ((String)(Object)(advertIdArray[1]));
        this.LEADBOLT = ((String)(Object)(advertIdArray[2]));
        }
    

        public virtual Direction[] getValidAdSpots()
        {
        return new Direction[0];
        }
    

        public virtual void process(GameState gameState)
        {
        }
    

        public virtual void processDemo(int32 state)
        {
        }
    

        public virtual void setShowAds()
        {
        }
    

        public virtual void setToggleAds(bool showAds)
        {
        }
    

        public virtual bool isShowAds()
        {
        return true;
        }
    }
}

