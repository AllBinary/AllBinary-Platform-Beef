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

    public class BasicPlayer : Player, TimeBaseInterface, Controllable2
    {
        public BasicArrayList listenersList;
        public TimeBase timeBase;
        public int32 stateP;
        public int32 loopCountP;
        public static String CONTROL_TYPE;

        static this()
        {
            BasicPlayer.CONTROL_TYPE = "ToneControl";
        }

        public void jfields_BasicPlayer()
        {
            this.listenersList = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_BasicPlayer();
        this.setLoopCount(0);
        this.setState(Player.JStatic.UNREALIZED);
        }
    

        public virtual String getContentType()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public virtual Control getControl(String controlType)
        {
        return new NullControl();
        }
    

        public virtual Control[] getControls()
        {
        return new Control[0];
        }
    

        public virtual void close()
        {
        }
    

        public virtual void addPlayerListener(PlayerListener playerListener)
        {
        if (!(this.listenersList.contains(playerListener)))
        {
            this.listenersList.add(playerListener);
        }
        }
    

        public virtual void removePlayerListener(PlayerListener playerListener)
        {
        this.listenersList.remove(playerListener);
        }
    

        public virtual int32 getState()
        {
        return this.stateP;
        }
    

        public virtual void setState(int32 state)
        {
        this.stateP = state;
        }
    

        public virtual int64 getDuration()
        {
        return 0;
        }
    

        public virtual int64 getMediaTime()
        {
        return 0;
        }
    

        public virtual TimeBase getTimeBase()
        {
        return this.timeBase;
        }
    

        public virtual void setTimeBase(TimeBase timeBase)
        {
        this.timeBase = timeBase;
        }
    

        public virtual void deallocate()
        {
        }
    

        public virtual void prefetch()
        {
        }
    

        public virtual void realize()
        {
        }
    

        public virtual void setLoopCount(int32 count)
        {
        this.loopCountP = count;
        }
    

        public virtual int32 getLoopCount()
        {
        return this.loopCountP;
        }
    

        public virtual int64 setMediaTime(int64 now)
        {
        return 0;
        }
    

        public virtual void start()
        {
        this.setState(Player.JStatic.STARTED);
        }
    

        public virtual void stop()
        {
        this.setState(Player.JStatic.PREFETCHED);
        }
    

        public virtual void setVolume(int32 leftVolume, int32 rightVolume)
        {
        }
    }
}

