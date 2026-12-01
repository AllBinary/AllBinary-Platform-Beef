// Generated Code Do Not Modify
namespace AllBinary
{

    public class BaseMusicService : Service
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public CommonStateStrings commonStateStrings;
        public String ALREADY_PLAYING;
        public String WAITING_FOR_MUSIC_TO_END;
        public MediaPlayer player;
        public int32 songId;
        public int32 leftVolume;
        public int32 rightVolume;

        public this()
        {
            this.jfields_BaseMusicService();
        }

        public void jfields_BaseMusicService()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.commonStateStrings = CommonStateStrings.getInstance();
            this.ALREADY_PLAYING = "This is one song per music service";
            this.WAITING_FOR_MUSIC_TO_END = "Waiting for music to end";
            this.player = NullAndroidCanvas.NULL_MEDIA_PLAYER;
            this.songId = -1;
            this.leftVolume = -1;
            this.rightVolume = -1;
        }
    

        public override IBinder onBind(Intent intent)
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.BIND);
        return null;
        }
    

        public override void onCreate()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.CREATE);
        }
    

        public override void onDestroy()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.DESTROY);
        if (!JR.same(this.player, NullAndroidCanvas.NULL_MEDIA_PLAYER))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.PAUSE);
            this.player.stop();
            this.player.reset();
            this.player.release();
        }
        }
    

        public virtual void pause()
        {
        if (!JR.same(this.player, NullAndroidCanvas.NULL_MEDIA_PLAYER))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.PAUSE);
            this.player.pause();
        }
        }
    

        public virtual void resume()
        {
        if ((!JR.same(this.player, NullAndroidCanvas.NULL_MEDIA_PLAYER)) && (!(this.player.isPlaying())))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.RESUME);
            this.player.start();
        }
        }
    

        public virtual void start()
        {
        this.player = MediaPlayer.create(this, this.songId);
        this.player.setVolume((((float)(this.leftVolume))) / 100.0f, (((float)(this.rightVolume))) / 100.0f);
        this.player.setLooping(false);
        this.player.start();
        }
    

        public override void onStart(Intent intent, int32 startid)
        {
        this.onStartCommandIntent(intent);
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.START);
        }
    

        public override int32 onStartCommand(Intent intent, int32 flags, int32 startId)
        {
        this.onStartCommandIntent(intent);
        return Service.START_STICKY;
        }
    

        public virtual void onStartCommandIntent(Intent intent)
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStateStrings.ON_START_COMMAND);
        MusicStrings musicStrings = MusicStrings.getInstance();
        if (intent != null)
        {
            int32 command = intent.getIntExtra(this.commonStateStrings.ON_START_COMMAND, -1);
            this.logUtil.putF(JR.cat(JR.str(CommonLabels.getInstance().COMMAND_LABEL), JR.str(command)), this, this.commonStateStrings.ON_START_COMMAND);
            if (command == 1)
            {
                this.pause();
                return;
            }
            else if (command == 2)
            {
                this.resume();
                return;
            }
            else
            {
                this.songId = intent.getIntExtra(musicStrings.SONG_EXTRA, -1);
                this.leftVolume = intent.getIntExtra(musicStrings.LEFT_VOLUME, -1);
                this.rightVolume = intent.getIntExtra(musicStrings.RIGHT_VOLUME, -1);
            }
        }
        else
        {
            { JR.Throw(new JRuntimeException("Started service without intent")); return; }
        }
        if (this.songId != (-1))
        {
            JSystem.gc();
            if ((!JR.same(this.player, NullAndroidCanvas.NULL_MEDIA_PLAYER)) && this.player.isPlaying())
            {
                MediaPlayer player = this.player;
                this.logUtil.putF(this.ALREADY_PLAYING, this, this.commonStateStrings.ON_START_COMMAND);
                Runnable runnable = new MusicRunnable(this, player, intent);
                Thread thread = new Thread(runnable);
                thread.start();
                return;
            }
            this.start();
        }
        }
    }

    public class MusicRunnable : ARunnable
    {
        public BaseMusicService baseMusicService;
        public MediaPlayer player;
        public Intent intent;
        

        public this(BaseMusicService baseMusicService, MediaPlayer player, Intent intent)
        {
            this.baseMusicService = baseMusicService;
            this.player = player;
            this.intent = intent;
        }
        

        public override void run()
        {
            LogUtil logUtil = LogUtil.getInstance();
            CommonStrings commonStrings = CommonStrings.getInstance();
            CommonStateStrings commonStateStrings = CommonStateStrings.getInstance();
            {
                while (this.player.isPlaying())
                {
                    logUtil.putF(this.baseMusicService.WAITING_FOR_MUSIC_TO_END, this, commonStateStrings.ON_START_COMMAND);
                    Thread.sleep(1200);
                }
                this.baseMusicService.onStartCommandIntent(this.intent);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                logUtil.put(commonStrings.EXCEPTION, this, commonStateStrings.ON_START_COMMAND, e);
            }
        }
    }
}

