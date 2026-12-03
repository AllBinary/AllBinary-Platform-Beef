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

    public class PlayerComposite : Controllable, Player
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public Player player;
        public TimeDelayHelper timeElapsedHelper;
        public GameTickTimeDelayHelper gameTickTimeDelayHelper;

        public void jfields_PlayerComposite()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.timeElapsedHelper = new TimeDelayHelper(0);
            this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
        }
    

        public this(Player player, int32 repeatTime)
        {
            this.jfields_PlayerComposite();
        this.player = player;
        this.timeElapsedHelper.delay = repeatTime;
        }
    

        public virtual void addPlayerListener(PlayerListener playerListener)
        {
        this.player.addPlayerListener(playerListener);
        }
    

        public virtual void removePlayerListener(PlayerListener playerListener)
        {
        this.player.removePlayerListener(playerListener);
        }
    

        public virtual void close()
        {
        this.player.close();
        }
    

        public virtual void deallocate()
        {
        this.player.deallocate();
        }
    

        public virtual String getContentType()
        {
        return this.player.getContentType();
        }
    

        public virtual int64 getDuration()
        {
        return this.player.getDuration();
        }
    

        public virtual int64 getMediaTime()
        {
        return this.player.getMediaTime();
        }
    

        public virtual TimeBase getTimeBase()
        {
        return (((TimeBaseInterface)(Object)(this.player))).getTimeBase();
        }
    

        public virtual void setTimeBase(TimeBase timeBase)
        {
        (((TimeBaseInterface)(Object)(this.player))).setTimeBase(timeBase);
        }
    

        public virtual void prefetch()
        {
        {
            this.player.prefetch();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "prefetch", e);
        }
        }
    

        public virtual void realize()
        {
        {
            this.player.realize();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "realize", e);
        }
        }
    

        public virtual int32 getState()
        {
        return this.player.getState();
        }
    

        public virtual void setLoopCount(int32 count)
        {
        this.player.setLoopCount(count);
        }
    

        public virtual int64 setMediaTime(int64 now)
        {
        {
            return this.player.setMediaTime(now);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "setMediaTime", e);
            return -1;
        }
        }
    

        public virtual void start()
        {
        {
            if (this.timeElapsedHelper.isTime(this.gameTickTimeDelayHelper.startTime))
            {
                this.player.start();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e);
        }
        }
    

        public virtual void stop()
        {
        {
            this.player.stop();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "stop", e);
        }
        }
    

        public virtual Control getControl(String controlType)
        {
        return this.player.getControl(controlType);
        }
    

        public virtual Control[] getControls()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setVolume(int32 leftVolume, int32 rightVolume)
        {
        Controllable2 controllable2 = (((Controllable2)(Object)(this.player)));
        controllable2.setVolume(leftVolume, rightVolume);
        }
    

        public virtual Player getPlayerP()
        {
        return this.player;
        }
    }
}

