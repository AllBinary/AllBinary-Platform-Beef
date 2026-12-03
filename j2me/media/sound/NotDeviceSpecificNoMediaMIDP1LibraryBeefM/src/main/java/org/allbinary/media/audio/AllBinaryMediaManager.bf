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
        public const String THIS = "AllBinaryMediaManagerNoMediaMIDP1";
    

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
    

        public static Player createPlayerFromInputStream(InputStream stream, String type)
        {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonString = CommonStrings.getInstance();
        logUtil.putF(commonString.START, AllBinaryMediaManager.THIS, "creatPlayer(InputStream)");
        return ((Player)(Object)(NoPlayer.NO_PLAYER));
        }
    

        public static Player createPlayer(String locator)
        {
        LogUtil logUtil = LogUtil.getInstance();
        CommonStrings commonString = CommonStrings.getInstance();
        logUtil.putF(commonString.START, AllBinaryMediaManager.THIS, "creatPlayer(locator)");
        return ((Player)(Object)(NoPlayer.NO_PLAYER));
        }
    

        public static void playTone(int32 frequency, int32 time, int32 volume)
        {
        }
    

        public static String[] getSupportedContentTypes(String protocol)
        {
        return StringUtil.getInstance().getArrayInstance();
        }
    

        public static String[] getSupportedProtocols(String content_type)
        {
        return StringUtil.getInstance().getArrayInstance();
        }
    }
}

