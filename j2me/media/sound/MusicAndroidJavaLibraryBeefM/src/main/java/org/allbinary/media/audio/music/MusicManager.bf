// Generated Code Do Not Modify
namespace AllBinary
{

    public class MusicManager
    {
        public String PLAY;
        public String FOR;
        public CommonStrings commonStrings;
        public MusicStrings musicStrings;
        public CommonStateStrings commonStateStrings;
        public BasicArrayListUtil basicArrayListUtil;
        public ResourceUtil resourceUtil;
        public AndroidServicesUtil androidServicesUtil;
        public GameTickTimeDelayHelper gameTickTimeDelayHelper;
        public TimeDelayHelper timeDelayHelper;
        public TimeDelayHelper timeDelayHelper2;
        public BasicArrayList songList;
        public Sound currentSongSound;
        public Sound nextSongSound;
        public int32 leftVolume;
        public int32 rightVolume;
        public String musicServiceClass;
        public Intent currentIntent;

        public void jfields_MusicManager()
        {
            this.PLAY = "Play ";
            this.FOR = " for: ";
            this.commonStrings = CommonStrings.getInstance();
            this.musicStrings = MusicStrings.getInstance();
            this.commonStateStrings = CommonStateStrings.getInstance();
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
            this.resourceUtil = ResourceUtil.getInstance();
            this.androidServicesUtil = AndroidServicesUtil.getInstance();
            this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
            this.timeDelayHelper = new TimeDelayHelper(0);
            this.timeDelayHelper2 = new TimeDelayHelper(1200);
            this.currentSongSound = NoSound.getInstance();
            this.nextSongSound = NoSound.getInstance();
            this.leftVolume = 100;
            this.rightVolume = 100;
        }
    

        public this(String musicServiceClass, BasicArrayList songList)
        {
            this.jfields_MusicManager();
        PreLogUtil.put(JR.cat(JR.str(this.commonStateStrings.CONTEXT), JR.str(this.resourceUtil.getContext())), this, this.commonStrings.CONSTRUCTOR);
        this.musicServiceClass = musicServiceClass;
        this.currentIntent = new Intent(this.resourceUtil.getContext(), musicServiceClass);
        this.songList = songList;
        }
    

        public virtual void nextSong(Sound nextSongSound, int32 leftVolume, int32 rightVolume)
        {
            var nextSongSound = nextSongSound;
        if (nextSongSound == null)
        {
            nextSongSound = NoSound.getInstance();
        }
        this.nextSongSound = nextSongSound;
        this.leftVolume = leftVolume;
        this.rightVolume = rightVolume;
        this.reset();
        }
    

        public virtual void reset()
        {
        this.timeDelayHelper.delay = 0;
        }
    

        public virtual void process()
        {
        if (this.songList.size() == 0)
        {
            return;
        }
        if (this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime))
        {
            this.startNewSong();
            return;
        }
        if (this.timeDelayHelper2.isTime(this.gameTickTimeDelayHelper.startTime))
        {
            if (this.androidServicesUtil.isServiceRunning(this.musicServiceClass))
            {
            }
            else
            {
                this.startNewSong();
            }
        }
        }
    

        public virtual void show()
        {
        for (int32 index = this.songList.size(); (--index) >= 0; )
        {
            Sound sound = ((Sound)(Object)(this.songList.get(index)));
            int64 duration = ((int64)(sound.getDuration()));
            PreLogUtil.put(JR.toString(new StringMaker().append_(this.PLAY).append_(sound.getResource()).append_(this.FOR).appendlong(duration)), this, this.commonStrings.PROCESS);
        }
        }
    

        public virtual void startNewSong()
        {
        {
            this.resourceUtil.getContext().stopService(this.currentIntent);
            if (JR.same(this.nextSongSound, NoSound.getInstance()))
            {
                this.currentSongSound = ((Sound)(Object)(this.basicArrayListUtil.getRandom(this.songList)));
            }
            else
            {
                this.currentSongSound = this.nextSongSound;
                this.nextSongSound = NoSound.getInstance();
            }
            int64 duration = ((int64)(this.currentSongSound.getDuration()));
            PreLogUtil.put(JR.toString(new StringMaker().append_(this.PLAY).append_(this.currentSongSound.getResource()).append_(this.FOR).appendlong(duration)), this, this.commonStrings.PROCESS);
            this.timeDelayHelper.delay = ((int32)(duration));
            this.currentIntent.putExtra(this.musicStrings.SONG_EXTRA, this.resourceUtil.getResourceId(this.currentSongSound.getResource()).intValue());
            this.currentIntent.putExtra(this.musicStrings.LEFT_VOLUME, this.leftVolume);
            this.currentIntent.putExtra(this.musicStrings.RIGHT_VOLUME, this.rightVolume);
            this.resourceUtil.getContext().startService(this.currentIntent);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String resource = StringUtil.getInstance().EMPTY_STRING;
            if (this.currentSongSound != null)
            {
                resource = this.currentSongSound.getResource();
            }
            PreLogUtil.putOE(JR.cat(JR.str(this.commonStrings.EXCEPTION_LABEL), JR.str(resource)), this, this.commonStrings.PROCESS, e);
        }
        }
    

        public virtual void stop()
        {
        this.resourceUtil.getContext().stopService(this.currentIntent);
        }
    

        public static void pause(Activity activity, String musicServiceClass)
        {
        CommonStateStrings commonStateStrings = CommonStateStrings.getInstance();
        Intent musicPauseIntent = new Intent(((Context)(Object)(activity)), musicServiceClass);
        musicPauseIntent.putExtra(commonStateStrings.ON_START_COMMAND, 1);
        activity.startService(musicPauseIntent);
        }
    

        public static void resume(Activity activity, String musicServiceClass)
        {
        if (AndroidServicesUtil.getInstance().isServiceRunning(musicServiceClass))
        {
            CommonStateStrings commonStateStrings = CommonStateStrings.getInstance();
            Intent musicResumeIntent = new Intent(activity, musicServiceClass);
            musicResumeIntent.putExtra(commonStateStrings.ON_START_COMMAND, 2);
            activity.startService(musicResumeIntent);
        }
        }
    }
}

