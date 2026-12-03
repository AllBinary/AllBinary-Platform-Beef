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

    public class PCClipWavPlayer : BasicPlayer, LineListener
    {
        public LogUtil logUtil;
        public AudioInputStream audioInputStream;
        public Clip clip;

        public void jfields_PCClipWavPlayer()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(InputStream inputStream)
        {
            this.jfields_PCClipWavPlayer();
        AudioInputStream audioInputStream = new AudioInputStream(new ByteArrayInputStream(NullUtil.getInstance().NULL_BYTE_ARRAY), NullAudioFormat.NULL_AUDIO_FORMAT, 0);
        Clip clip = new NullClip();
        {
            audioInputStream = AudioSystem.getAudioInputStream(inputStream);
            clip = this.create(audioInputStream);
            if (clip == null)
            {
                this.logUtil.put("Clip was null", this, this.commonStrings.CONSTRUCTOR, new JException());
                { JR.Throw(new JRuntimeException()); return; }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
        }
        this.audioInputStream = audioInputStream;
        this.clip = clip;
        }
    

        public override void close()
        {
        MusicThreadPool.getInstance().runTask(new PCClipWavPlayer_jAnon1(this));
        }
    

        public void close2()
        {
        this.clip.drain();
        this.clip.flush();
        this.clip.close();
        }
    

        public override String getContentType()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public override void start()
        {
        MusicThreadPool.getInstance().runTask(new PCClipWavPlayer_jAnon2(this));
        }
    

        public void start2()
        {
        this.clip.setFramePosition(0);
        this.clip.loop(this.getLoopCount());
        this.clip.start();
        base.start();
        }
    

        public Clip create(AudioInputStream audioInputStream)
        {
        Clip clip = AudioSystem.getClip();
        clip.addLineListener(this);
        clip.open(audioInputStream);
        return clip;
        }
    

        public override void stop()
        {
        MusicThreadPool.getInstance().runTask(new PCClipWavPlayer_jAnon3(this));
        }
    

        public void stop2()
        {
        this.clip.stop();
        base.stop();
        }
    

        public override Control getControl(String controlType)
        {
        return new NullControl();
        }
    

        public override Control[] getControls()
        {
        return new Control[0];
        }
    

        public override void setVolume(int32 leftVolume, int32 rightVolume)
        {
        this.setVolumeF((((float)(leftVolume))) / 100.0f);
        }
    

        public float getVolume()
        {
        FloatControl masterGainFloatControl = ((FloatControl)(Object)(this.clip.getControl(FloatControl.Type.MASTER_GAIN)));
        return ((float)(JMath.pow(10.0f, masterGainFloatControl.getValue() / 20.0f)));
        }
    

        public void setVolumeF(float volume)
        {
        if ((volume < 0.0f) || (volume > 1.0f))
        {
            { JR.Throw(new JIllegalArgumentException(JR.cat("Volume: ", JR.str(volume)))); return; }
        }
        FloatControl masterGainFloatControl = ((FloatControl)(Object)(this.clip.getControl(FloatControl.Type.MASTER_GAIN)));
        masterGainFloatControl.setValue(20.0f * (((float)(JMath.log10(volume)))));
        }
    

        public override int64 getDuration()
        {
        return this.clip.getMicrosecondLength() / 1000;
        }
    

        public virtual void update(LineEvent event)
        {
        if (JR.equals(event.getType(), LineEvent.Type.STOP))
        {
            int32 size = this.listenersList.size();
            for (int32 index = 0; index < size; index++)
            {
                PlayerListener listener = ((PlayerListener)(Object)(this.listenersList.get(size)));
                listener.playerUpdate(this, PlayerListener.JStatic.END_OF_MEDIA, null);
            }
        }
        }
    }

    public class PCClipWavPlayer_jAnon1 : ARunnable
    {
        public PCClipWavPlayer jouter;

        public this(PCClipWavPlayer jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void run()
        {
                {
                    this.jouter.close2();
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    PreLogUtil.putOE(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.PROCESS, e);
                }
        }
    }

    public class PCClipWavPlayer_jAnon2 : ARunnable
    {
        public PCClipWavPlayer jouter;

        public this(PCClipWavPlayer jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void run()
        {
                {
                    this.jouter.start2();
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    PreLogUtil.putOE(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.PROCESS, e);
                }
        }
    }

    public class PCClipWavPlayer_jAnon3 : ARunnable
    {
        public PCClipWavPlayer jouter;

        public this(PCClipWavPlayer jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void run()
        {
                {
                    this.jouter.stop2();
                }
                if (JR.jcatching)
                {
                    JException e = (JException)(JR.jcaught);
                    PreLogUtil.putOE(this.jouter.commonStrings.EXCEPTION, this, this.jouter.commonStrings.PROCESS, e);
                }
        }
    }
}

