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

    public class Sound : SoundInterface, Runnable
    {
        public String resource;
        public Player player;

        public void jfields_Sound()
        {
            this.player = NoPlayer.NO_PLAYER;
        }
    

        public this(String resource)
        {
            this.jfields_Sound();
        this.resource = resource;
        }
    

        public virtual String getResource()
        {
        return this.resource;
        }
    

        public virtual Player getPlayerP()
        {
        return this.player;
        }
    

        public virtual void setPlayerP(Player player)
        {
        this.player = player;
        }
    

        public virtual void init()
        {
        }
    

        public virtual int32 getDuration()
        {
        return -1;
        }
    

        public virtual void run()
        {
        {
            this.player.start();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            PreLogUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN);
        }
        }
    }
}

