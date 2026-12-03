// Generated Code Do Not Modify
namespace AllBinary
{

    public class MusicManager
    {
        public CommonStrings commonStrings;
        public CommonSeps commonSeps;
        public BasicArrayListUtil basicArrayListUtil;
        public GameTickTimeDelayHelper gameTickTimeDelayHelper;
        public PlayerStateUtil playerStateUtil;
        public TimeDelayHelper timeDelayHelper;
        public PlayerListener playerListener;
        public String PLAY;
        public String SONG;
        public String NEXT_SONG;
        public String STOPPING;
        public String ENDING;
        public String WAITING_FOR_MEDIA_TO_END;
        public String ALREADY_PLAYING;
        public String ALREADY_ENDED;
        public BasicArrayList songList;
        public Sound currentSongSound;
        public Sound nextSongSound;
        public bool reset;
        public bool noDuration;
        public bool stopped;

        public void jfields_MusicManager()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
            this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory.getInstance();
            this.playerStateUtil = PlayerStateUtil.getInstance();
            this.timeDelayHelper = new TimeDelayHelper(0);
            this.playerListener = new MusicManagerPlayerListener(this);
            this.PLAY = "Play ";
            this.SONG = " for: ";
            this.NEXT_SONG = JR.cat(JR.str(CommonLabels.getInstance().NEXT), " Song: ");
            this.STOPPING = "Stopping Current Song: ";
            this.ENDING = "Ending Current Song: ";
            this.WAITING_FOR_MEDIA_TO_END = "Waiting for media to end";
            this.ALREADY_PLAYING = "Already Playing: ";
            this.ALREADY_ENDED = "Last Song already ended: ";
            this.currentSongSound = NoSound.getInstance();
            this.nextSongSound = NoSound.getInstance();
            this.stopped = true;
        }
    

        public this(String musicServiceClass, BasicArrayList songList)
        {
            this.jfields_MusicManager();
        this.songList = songList;
        }
    

        public virtual void startNewSong()
        {
        if (JR.same(this.nextSongSound, NoSound.getInstance()))
        {
            Sound randomSongSound = ((Sound)(Object)(this.basicArrayListUtil.getRandom(this.songList)));
            this.nextSong(randomSongSound, 0, 0);
        }
        this.process();
        }
    

        public virtual void nextSong(Sound nextSongSound, int32 leftVolume, int32 rightVolume)
        {
        PreLogUtil.put(JR.toString(new StringMaker().append_(this.NEXT_SONG).append_(nextSongSound.getResource())), this, this.commonStrings.PROCESS);
        this.nextSongSound = nextSongSound;
        this.reset();
        this.stopped = false;
        }
    

        public virtual void reset()
        {
        this.reset = true;
        }
    

        public virtual void process()
        {
        {
            if (this.stopped)
            {
                return;
            }
            if (this.songList.size() == 0)
            {
                return;
            }
            if ((this.timeDelayHelper.isTime(this.gameTickTimeDelayHelper.startTime) && (!(this.noDuration))) || this.reset)
            {
                this.reset = false;
                this.noDuration = false;
                Sound endingCurrentSongSound = this.currentSongSound;
                Sound nextSongSound = this.nextSongSound;
                this.nextSongSound = NoSound.getInstance();
                if (JR.same(nextSongSound, NoSound.getInstance()))
                {
                    this.currentSongSound = ((Sound)(Object)(BasicArrayListUtil.getInstance().getRandom(this.songList)));
                }
                else
                {
                    this.currentSongSound = nextSongSound;
                }
                Sound startingCurrentSongSound = this.currentSongSound;
                int64 duration = ((int64)(this.currentSongSound.getDuration()));
                this.timeDelayHelper.delay = ((int32)(duration));
                if (duration <= 0)
                {
                    String NO_DURATION_FOR = "No Duration for: ";
                    PreLogUtil.put(JR.toString(new StringMaker().append_(NO_DURATION_FOR).append_(this.currentSongSound.getResource())), this, this.commonStrings.PROCESS);
                    this.currentSongSound.getPlayerP().addPlayerListener(this.playerListener);
                    this.noDuration = true;
                }
                if (!JR.same(endingCurrentSongSound, NoSound.getInstance()))
                {
                    if ((JR.same(endingCurrentSongSound, startingCurrentSongSound)) && (endingCurrentSongSound.getPlayerP().getState() == Player.JStatic.STARTED))
                    {
                        PreLogUtil.put(JR.toString(new StringMaker().append_(this.ALREADY_PLAYING).append_(endingCurrentSongSound.getResource())), this, this.commonStrings.PROCESS);
                        PreLogUtil.put(JR.toString(new StringMaker().append_(this.STOPPING).append_(endingCurrentSongSound.getResource()).append_(this.SONG).appendlong(duration)), this, this.commonStrings.PROCESS);
                        endingCurrentSongSound.getPlayerP().stop();
                        this.waitForStateChange(endingCurrentSongSound, startingCurrentSongSound);
                    }
                    else
                    {
                        if (endingCurrentSongSound.getPlayerP().getState() == Player.JStatic.STARTED)
                        {
                            PreLogUtil.put(JR.toString(new StringMaker().append_(this.STOPPING).append_(endingCurrentSongSound.getResource()).append_(this.SONG).appendlong(duration)), this, this.commonStrings.PROCESS);
                            endingCurrentSongSound.getPlayerP().stop();
                            this.waitForStateChange(endingCurrentSongSound, startingCurrentSongSound);
                        }
                        else
                        {
                            PreLogUtil.put(JR.toString(new StringMaker().append_(this.ALREADY_ENDED).append_(this.PLAY).append_(startingCurrentSongSound.getResource())), this, this.commonStrings.PROCESS);
                            if (AvianUtil.isAvian())
                            {
                                endingCurrentSongSound.getPlayerP().stop();
                                startingCurrentSongSound.getPlayerP().stop();
                            }
                            startingCurrentSongSound.getPlayerP().start();
                        }
                    }
                }
                else
                {
                    PreLogUtil.put(JR.toString(new StringMaker().append_(this.PLAY).append_(this.currentSongSound.getResource()).append_(this.SONG).appendlong(duration)), this, this.commonStrings.PROCESS);
                    this.currentSongSound.getPlayerP().start();
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String resource = StringUtil.getInstance().EMPTY_STRING;
            if (!JR.same(this.currentSongSound, NoSound.getInstance()))
            {
                resource = this.currentSongSound.getResource();
            }
            PreLogUtil.putOE(JR.cat(JR.str(this.commonStrings.EXCEPTION_LABEL), JR.str(resource)), this, this.commonStrings.PROCESS, e);
        }
        }
    

        public void waitForStateChange(Sound endingCurrentSongSound, Sound startingCurrentSongSound)
        {
        while (endingCurrentSongSound.getPlayerP().getState() == Player.JStatic.STARTED)
        {
            PreLogUtil.put(this.WAITING_FOR_MEDIA_TO_END, this, this.commonStrings.PROCESS);
            Thread.sleep(100);
        }
        PreLogUtil.put(JR.toString(new StringMaker().append_(this.playerStateUtil.convert(endingCurrentSongSound.getPlayerP().getState())).append_(this.commonSeps.SPACE).append_(this.PLAY).append_(startingCurrentSongSound.getResource())), this, this.commonStrings.PROCESS);
        startingCurrentSongSound.getPlayerP().start();
        }
    

        public virtual void stop()
        {
        {
            Sound currentSongSound = this.currentSongSound;
            if (!JR.same(currentSongSound, NoSound.getInstance()))
            {
                this.stopped = true;
                PreLogUtil.put(JR.toString(new StringMaker().append_(this.ENDING).append_(currentSongSound.getResource())), this, this.commonStrings.PROCESS);
                currentSongSound.getPlayerP().stop();
            }
            this.timeDelayHelper.setStartTime(0);
            PreLogUtil.put(JR.toString(new StringMaker().append_(this.commonStrings.END).append_(StringUtil.getInstance().toString(currentSongSound))), this, this.commonStrings.END);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String resource = StringUtil.getInstance().EMPTY_STRING;
            if (!JR.same(currentSongSound, NoSound.getInstance()))
            {
                resource = currentSongSound.getResource();
            }
            PreLogUtil.putOE(JR.cat(JR.str(this.commonStrings.EXCEPTION_LABEL), JR.str(resource)), this, this.commonStrings.END, e);
        }
        }
    }

    public class MusicManagerPlayerListener : PlayerListener
    {
        public MusicManager musicManager;
        

        public this(MusicManager musicManager)
        {
            this.musicManager = musicManager;
        }
        

        public virtual void playerUpdate(Player player, String event, Object eventData)
        {
            PreLogUtil.put(event, this, this.musicManager.commonStrings.PROCESS);
            if (((JR.sameString(event, PlayerListener.JStatic.END_OF_MEDIA)) || (JR.sameString(event, PlayerListener.JStatic.STOPPED))) || (JR.same(event, PlayerListener.JStatic.CLOSED)))
            {
                this.musicManager.reset();
            }
        }
    }
}

