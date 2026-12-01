// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class GameAdStateBase
    {
        public AdConfiguration adConfigurationP;
        public Advertisements advertisementsP;
        public bool okayToShowAdsP;

        public void jfields_GameAdStateBase()
        {
            this.advertisementsP = new Advertisements();
        }
    

        public this(AdConfiguration adConfiguration)
        {
            this.jfields_GameAdStateBase();
        this.adConfigurationP = adConfiguration;
        }
    

        public virtual void initViewArray(Object[] viewArray)
        {
        }
    

        public virtual void onStart(Object anyType)
        {
        this.init();
        }
    

        public virtual void init()
        {
        }
    

        public virtual bool isShowingAtLocation(int32 location)
        {
        return false;
        }
    

        public virtual bool isShowingAt()
        {
        return false;
        }
    

        public virtual void show()
        {
        }
    

        public virtual void hide()
        {
        }
    

        public virtual void onEvent(AllBinaryEventObject eventObject)
        {
        ForcedLogUtil.log(EventStrings.getInstance().PERFORMANCE_MESSAGE, this);
        }
    

        public virtual void processAdState(GameState gameState, GameType gameType)
        {
        }
    

        public virtual void processPageAdState()
        {
        }
    

        public virtual void playingAdState()
        {
        }
    

        public virtual void playingAdStateWH(int32 width, int32 height)
        {
        }
    

        public virtual void notPlayingAdState()
        {
        }
    

        public virtual void setGameIsReady(bool gameIsReady)
        {
        }
    

        public virtual bool isGameIsReady()
        {
        return false;
        }
    

        public virtual Advertisements getAdvertisements()
        {
        return this.advertisementsP;
        }
    

        public virtual AdConfiguration getAdConfiguration()
        {
        return this.adConfigurationP;
        }
    

        public virtual bool isOkayToShowPageAd()
        {
        return false;
        }
    

        public virtual void setOkayToShowAds(bool okayToShowAds)
        {
        this.okayToShowAdsP = okayToShowAds;
        }
    

        public virtual bool isOkayToShowAds()
        {
        return this.okayToShowAdsP;
        }
    

        public virtual bool isEnabled()
        {
        return false;
        }
    }
}

