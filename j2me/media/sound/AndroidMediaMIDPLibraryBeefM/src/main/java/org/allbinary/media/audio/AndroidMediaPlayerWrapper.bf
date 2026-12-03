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

    public class AndroidMediaPlayerWrapper : BasicPlayer
    {
        public LogUtil logUtil;
        public MediaPlayer mediaPlayer;
        public static AndroidMediaPlayerWrapper NULL_ANDROID_MEDIA_PLAYER_WRAPPER;

        static this()
        {
            AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER = AndroidMediaPlayerWrapper.createPlayerWrapper();
        }

        public void jfields_AndroidMediaPlayerWrapper()
        {
            this.logUtil = LogUtil.getInstance();
            this.mediaPlayer = NullAndroidCanvas.NULL_MEDIA_PLAYER;
        }
    

        public static AndroidMediaPlayerWrapper createPlayerWrapper()
        {
        {
            return new AndroidMediaPlayerWrapper(StringUtil.getInstance().EMPTY_STRING);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(new JRuntimeException()); return default; }
        }
        }
    

        public this(String resource)
        {
            this.jfields_AndroidMediaPlayerWrapper();
        {
            if (JR.sameString(resource, StringUtil.getInstance().EMPTY_STRING))
            {
            }
            else
            {
                ResourceUtil resourceUtil = ResourceUtil.getInstance();
                MediaPlayer mediaPlayer = MediaPlayer.create(resourceUtil.getContext(), resourceUtil.getResourceId(resource).intValue());
                if (mediaPlayer == null)
                {
                    { JR.Throw(new JException(JR.toString(new StringMaker().append_("Failed to create media player for: ").append_(resource).append_(" with id: ").append_(JR.toString(resourceUtil.getResourceId(resource)))))); return; }
                }
                this.setMediaPlayer(mediaPlayer);
                this.mediaPlayer.setLooping(false);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(JR.cat(JR.str(this.commonStrings.EXCEPTION_LABEL), JR.str(resource)), this, this.commonStrings.CONSTRUCTOR, e);
            { JR.Throw(e); return; }
        }
        }
    

        public override void setLoopCount(int32 count)
        {
        base.setLoopCount(count);
        if ((!JR.same(this.mediaPlayer, NullAndroidCanvas.NULL_MEDIA_PLAYER)) && (this.mediaPlayer != null))
        {
            if (count == 0)
            {
                this.mediaPlayer.setLooping(false);
            }
            else
            {
            }
        }
        }
    

        public override void addPlayerListener(PlayerListener playerListener)
        {
        base.addPlayerListener(playerListener);
        }
    

        public override void removePlayerListener(PlayerListener playerListener)
        {
        base.removePlayerListener(playerListener);
        }
    

        public override int32 getState()
        {
        if (this.mediaPlayer.isPlaying())
        {
            return Player.JStatic.STARTED;
        }
        else
        {
            return Player.JStatic.PREFETCHED;
        }
        }
    

        public override void close()
        {
        {
            this.mediaPlayer.release();
            this.mediaPlayer = NullAndroidCanvas.NULL_MEDIA_PLAYER;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CLOSE, e);
        }
        }
    

        public override void start()
        {
        {
            if (this.mediaPlayer.isPlaying())
            {
                this.mediaPlayer.pause();
                this.mediaPlayer.seekTo(0);
            }
            this.mediaPlayer.start();
            base.start();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e);
        }
        }
    

        public override void stop()
        {
        {
            this.mediaPlayer.stop();
            this.mediaPlayer.prepare();
            base.stop();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "stop", e);
        }
        }
    

        public virtual void update(String event)
        {
        this.logUtil.putF(JR.cat("LineEvent: ", JR.str(event)), this, this.commonStrings.UPDATE);
        int32 size = this.listenersList.size();
        for (int32 index = 0; index < size; index++)
        {
            PlayerListener listener = ((PlayerListener)(Object)(this.listenersList.objectArray[index]));
            listener.playerUpdate(this, event, NullUtil.getInstance().NULL_OBJECT);
        }
        }
    

        public override void setVolume(int32 leftVolume, int32 rightVolume)
        {
        this.mediaPlayer.setVolume((((float)(leftVolume))) / 100.0f, (((float)(rightVolume))) / 100.0f);
        }
    

        public override int64 getDuration()
        {
        return ((int64)(this.mediaPlayer.getDuration()));
        }
    

        public virtual void setMediaPlayer(MediaPlayer mediaPlayer)
        {
        this.mediaPlayer = mediaPlayer;
        }
    

        public virtual MediaPlayer getMediaPlayer()
        {
        return this.mediaPlayer;
        }
    }
}

