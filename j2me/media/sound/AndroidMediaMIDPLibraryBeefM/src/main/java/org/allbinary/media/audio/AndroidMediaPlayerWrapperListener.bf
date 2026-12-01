// Generated Code Do Not Modify
namespace AllBinary
{

    public class AndroidMediaPlayerWrapperListener
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public AndroidMediaPlayerWrapper androidMediaPlayerWrapper;
        public OnBufferingUpdateListener mOnBufferingUpdateListener;
        public OnPreparedListener mOnPreparedListener;
        public OnErrorListener mOnErrorListener;
        public OnCompletionListener mOnCompletionListener;

        public void jfields_AndroidMediaPlayerWrapperListener()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.androidMediaPlayerWrapper = AndroidMediaPlayerWrapper.NULL_ANDROID_MEDIA_PLAYER_WRAPPER;
            this.mOnBufferingUpdateListener = new AndroidMediaPlayerOnBufferingUpdateListener(this);
            this.mOnPreparedListener = new AndroidMediaPlayerOnPreparedListener(this);
            this.mOnErrorListener = new AndroidMediaPlayerOnErrorListener(this);
            this.mOnCompletionListener = new AndroidMediaPlayerOnCompletionListener(this);
        }
    

        public this(AndroidMediaPlayerWrapper androidMediaPlayerWrapper)
        {
            this.jfields_AndroidMediaPlayerWrapperListener();
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
            this.androidMediaPlayerWrapper = androidMediaPlayerWrapper;
            MediaPlayer mediaPlayer = androidMediaPlayerWrapper.getMediaPlayer();
            mediaPlayer.setOnCompletionListener(this.mOnCompletionListener);
            mediaPlayer.setOnBufferingUpdateListener(this.mOnBufferingUpdateListener);
            mediaPlayer.setOnPreparedListener(this.mOnPreparedListener);
            mediaPlayer.setOnErrorListener(this.mOnErrorListener);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        }
    }

    public class MediaPlayerOnBufferingUpdateListener : OnBufferingUpdateListener
    {

        public this()
        {
        }
        

        public virtual void onBufferingUpdate(MediaPlayer mediaPlayer, int32 i)
        {
        }
    }

    public class MediaPlayerOnPreparedListener : OnPreparedListener
    {

        public this()
        {
        }
        

        public virtual void onPrepared(MediaPlayer mp)
        {
        }
    }

    public class MediaPlayerOnErrorListener : OnErrorListener
    {

        public this()
        {
        }
        

        public virtual bool onError(MediaPlayer mp, int32 what, int32 extra)
        {
            return false;
        }
    }

    public class MediaPlayerOnCompletionListener : OnCompletionListener
    {

        public this()
        {
        }
        

        public virtual void onCompletion(MediaPlayer mp)
        {
        }
    }

    public class AndroidMediaPlayerOnBufferingUpdateListener : MediaPlayerOnBufferingUpdateListener
    {
        public String ON_BUFFERING_UPDATE;
        public AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener;

        public void jfields_AndroidMediaPlayerOnBufferingUpdateListener()
        {
            this.ON_BUFFERING_UPDATE = "onBufferingUpdate()";
        }
        

        public this(AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
        {
            this.jfields_AndroidMediaPlayerOnBufferingUpdateListener();
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
        }
        

        public virtual void onBufferingUpdate(MediaPlayer mediaPlayer, int32 i)
        {
            LogUtil logUtil = LogUtil.getInstance();
            logUtil.putF(JR.toString(new StringMaker().append_("Update buffer: ").appendint(i).append_("%")), this, this.ON_BUFFERING_UPDATE);
            this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update(PlayerListener.JStatic.DEVICE_UNAVAILABLE);
        }
    }

    public class AndroidMediaPlayerOnPreparedListener : MediaPlayerOnPreparedListener
    {
        public String ON_PREPARE;
        public AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener;

        public void jfields_AndroidMediaPlayerOnPreparedListener()
        {
            this.ON_PREPARE = "onPrepare()";
        }
        

        public this(AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
        {
            this.jfields_AndroidMediaPlayerOnPreparedListener();
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
        }
        

        public virtual void onPrepared(MediaPlayer mp)
        {
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.putF(commonStrings.START, this, this.ON_PREPARE);
            this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update(PlayerListener.JStatic.DEVICE_AVAILABLE);
        }
    }

    public class AndroidMediaPlayerOnErrorListener : MediaPlayerOnErrorListener
    {
        public String ON_ERROR;
        public AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener;

        public void jfields_AndroidMediaPlayerOnErrorListener()
        {
            this.ON_ERROR = "onError()";
        }
        

        public this(AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
        {
            this.jfields_AndroidMediaPlayerOnErrorListener();
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
        }
        

        public virtual bool onError(MediaPlayer mp, int32 what, int32 extra)
        {
            LogUtil logUtil = LogUtil.getInstance();
            logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().START_LABEL).append_("What: ").appendint(what).append_(" Extra: ").appendint(extra)), this, this.ON_ERROR);
            this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update(PlayerListener.JStatic.ERROR);
            return true;
        }
    }

    public class AndroidMediaPlayerOnCompletionListener : MediaPlayerOnCompletionListener
    {
        public String ON_COMPLETE;
        public AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener;

        public void jfields_AndroidMediaPlayerOnCompletionListener()
        {
            this.ON_COMPLETE = "onComplete()";
        }
        

        public this(AndroidMediaPlayerWrapperListener androidMediaPlayerWrapperListener)
        {
            this.jfields_AndroidMediaPlayerOnCompletionListener();
            this.androidMediaPlayerWrapperListener = androidMediaPlayerWrapperListener;
        }
        

        public virtual void onCompletion(MediaPlayer mp)
        {
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.putF(commonStrings.START, this, this.ON_COMPLETE);
            this.androidMediaPlayerWrapperListener.androidMediaPlayerWrapper.update(PlayerListener.JStatic.END_OF_MEDIA);
        }
    }
}

