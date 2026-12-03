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

    public class AllBinaryMediaManager
    {
        public const String THIS = "AllBinaryMediaManagerAndroid";
        public static int32 mostUsedTotal;

        static this()
        {
            AllBinaryMediaManager.mostUsedTotal = 0;
        }
    

        public this()
        {
        }
    

        public static bool isMuted()
        {
        return false;
        }
    

        public static void setMuted(bool aMuted)
        {
        }
    

        public static bool update()
        {
        return true;
        }
    

        public static void init(SoundsFactoryInterface soundsFactoryInterface)
        {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonString = CommonStrings.getInstance();
        logUtil.putF(commonString.START, AllBinaryMediaManager.THIS, commonString.INIT);
        AllBinaryMediaManager.shutdown(soundsFactoryInterface);
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Media Manager");
        TsUtil.getInstance().gc();
        new Sounds(soundsFactoryInterface).init();
        logUtil.putF(commonString.END, AllBinaryMediaManager.THIS, commonString.INIT);
        }
    

        public static void shutdown(SoundsFactoryInterface soundsFactoryInterface)
        {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonString = CommonStrings.getInstance();
        logUtil.putF(commonString.START, AllBinaryMediaManager.THIS, "shutdown");
        if (soundsFactoryInterface.isInitialized())
        {
            new Sounds(soundsFactoryInterface).stopAll();
            Sound[] soundInterfaceArray = soundsFactoryInterface.getSoundInterfaceArray();
            Player player = null;
            Player player2 = null;
            AndroidMediaPlayerWrapper androidMediaPlayerWrapper = null;
            for (int32 i = 0; i < ((int32)soundInterfaceArray.Count); i++)
            {
                if (soundInterfaceArray[i] != null)
                {
                    player = soundInterfaceArray[i].getPlayerP();
                    if (player != null)
                    {
                        player2 = (((PlayerComposite)(Object)(player))).getPlayerP();
                        if ((player2 is AndroidMediaPlayerWrapper))
                        {
                            androidMediaPlayerWrapper = ((AndroidMediaPlayerWrapper)(Object)(player2));
                            MediaPlayerUtil.getInstance().waitForMediaPlayer(androidMediaPlayerWrapper.getMediaPlayer());
                        }
                        else
                        {
                            { JR.Throw(new JException(JR.cat("Unknown Property Player: ", JR.str(JR.getClass(player))))); return; }
                        }
                    }
                }
            }
            new Sounds(soundsFactoryInterface).closeAll();
            TsUtil.getInstance().gc();
            soundsFactoryInterface.setInitialized(false);
            AllBinaryMediaManager.mostUsedTotal = 0;
        }
        logUtil.putF(commonString.START, AllBinaryMediaManager.THIS, "shutdown");
        }
    

        public static Player createPlayer(String resource)
        {
        AllBinaryMediaManager.mostUsedTotal++;
        LogUtil logUtil = LogUtil.getInstance();
        if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().SOUND))
        {
            {
                return new AndroidMediaPlayerWrapper(resource);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                logUtil.put(JR.cat(JR.cat("Could not create AndroidMediaPlayerWrapper using NoPlayer at ", JR.str(CommonLabels.getInstance().TOTAL_LABEL)), JR.str(AllBinaryMediaManager.mostUsedTotal)), AllBinaryMediaManager.THIS, "createPlayer", e);
                return NoPlayer.NO_PLAYER;
            }
        }
        else
        {
            return NoPlayer.NO_PLAYER;
        }
        }
    

        public static Player createPlayerFromInputStream(InputStream stream, String type)
        {
        { JR.Throw(new MediaException("No Input Stream Player")); return default; }
        }
    

        public static void playTone(int32 frequency, int32 time, int32 volume)
        {
        { JR.Throw(new MediaException("No Tone Player")); return; }
        }
    

        public static bool isInitialized()
        {
        return true;
        }
    }
}

