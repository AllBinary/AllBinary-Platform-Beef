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

    public class MediaPlayerUtil
    {
        public LogUtil logUtil;
        public static MediaPlayerUtil instance;

        static this()
        {
            MediaPlayerUtil.instance = new MediaPlayerUtil();
        }

        public this()
        {
            this.jfields_MediaPlayerUtil();
        }

        public void jfields_MediaPlayerUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static MediaPlayerUtil getInstance()
        {
        return MediaPlayerUtil.instance;
        }
    

        public virtual void waitForMediaPlayer(MediaPlayer mediaPlayer)
        {
        String MESSAGE = "Not Stopped Waiting";
        String METHOD_NAME = "wait";
        int32 index = 0;
        while (mediaPlayer.isPlaying() && (index < 50))
        {
            this.logUtil.putF(MESSAGE, this, METHOD_NAME);
            Thread.sleep(100);
            index++;
        }
        }
    }
}

