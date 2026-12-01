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
        public const String THIS = "AllBinaryMediaManagerPC";
        public const String CREATE_PLAYER = "createPlayer";
    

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
        ProgressCanvasFactory.getInstance().addNormalPortion(50, "Media Manager");
        new Sounds(soundsFactoryInterface).init();
        }
    

        public static void shutdown(SoundsFactoryInterface soundsFactoryInterface)
        {
        new Sounds(soundsFactoryInterface).stopAll();
        new Sounds(soundsFactoryInterface).closeAll();
        TsUtil.getInstance().gc();
        }
    

        public static Player createPlayer(String resource)
        {
        if (JString.startsWith(resource, Manager.TONE_DEVICE_LOCATOR))
        {
            return AllBinaryMediaManager.createPlayerFromInputStream(new ByteArrayInputStream(NullUtil.getInstance().NULL_BYTE_ARRAY), AudioContentTypeDataFactory.getInstance().MIME_AUDIO_TONE.getName());
        }
        else if (Features.getInstance().isFeature(GameFeatureFactory.getInstance().SOUND))
        {
            {
                InputStream inputStream = ResourceUtil.getInstance().getResourceAsStream(resource);
                BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStream);
                return new PCClipWavPlayer(bufferedInputStream);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                LogUtil logUtil = LogUtil.getInstance();
                CommonStrings commonString = CommonStrings.getInstance();
                logUtil.put(commonString.EXCEPTION, AllBinaryMediaManager.THIS, AllBinaryMediaManager.CREATE_PLAYER, e);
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
        { JR.Throw(new MediaException("No Impl")); return default; }
        }
    

        public static void playTone(int32 frequency, int32 time, int32 volume)
        {
        { JR.Throw(new MediaException("No Impl")); return; }
        }
    

        public static bool isInitialized()
        {
        return true;
        }
    }
}

