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

    public class Sounds
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public SoundStrings soundStrings;
        public SoundsFactoryInterface soundsFactoryInterface;

        public void jfields_Sounds()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.soundStrings = SoundStrings.getInstance();
        }
    

        public this(SoundsFactoryInterface soundsFactoryInterface)
        {
            this.jfields_Sounds();
        this.soundsFactoryInterface = soundsFactoryInterface;
        }
    

        public virtual void init()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.INIT);
        CommonLabels commonLabels = CommonLabels.getInstance();
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        this.soundsFactoryInterface.init();
        Sound[] soundInterfaceArray = this.soundsFactoryInterface.getSoundInterfaceArray();
        SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
        Object indexInteger = null;
        String indexString = null;
        StringMaker stringBuffer = new StringMaker();
        for (int32 i = 0; i < ((int32)soundInterfaceArray.Count); i++)
        {
            Sound soundInterfaceCanBeNull = soundInterfaceArray[i];
            if (soundInterfaceCanBeNull != null)
            {
                indexInteger = smallIntegerSingletonFactory.getAt(i);
                indexString = JR.toString(indexInteger);
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(commonLabels.INDEX_LABEL);
                stringBuffer.append_(indexString);
                stringBuffer.append_(this.soundStrings.SOUND);
                stringBuffer.append_(JR.getClass(soundInterfaceCanBeNull));
                this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.INIT);
                soundInterfaceCanBeNull.init();
                progressCanvas.addNormalPortion(100, JR.toString(new StringMaker().append_(this.soundStrings.INIT_SOUND).append_(indexString)));
            }
        }
        this.soundsFactoryInterface.setInitialized(true);
        this.logUtil.putF(this.commonStrings.END, this, this.commonStrings.INIT);
        }
    

        public virtual void stopAll()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.soundStrings.STOP_ALL);
        Sound[] soundInterfaceArray = this.soundsFactoryInterface.getSoundInterfaceArray();
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        Player player = null;
        for (int32 index = 0; index < ((int32)soundInterfaceArray.Count); index++)
        {
            if (soundInterfaceArray[index] != null)
            {
                player = soundInterfaceArray[index].getPlayerP();
                if (player != null)
                {
                    player.stop();
                    progressCanvas.addPortion(100, this.soundStrings.STOPPING_SOUND, index);
                }
            }
        }
        }
    

        public virtual void closeAll()
        {
        this.logUtil.putF(this.commonStrings.START, this, this.soundStrings.CLOSE_ALL);
        Sound[] soundInterfaceArray = this.soundsFactoryInterface.getSoundInterfaceArray();
        ProgressCanvas progressCanvas = ProgressCanvasFactory.getInstance();
        Player player = null;
        for (int32 index = 0; index < ((int32)soundInterfaceArray.Count); index++)
        {
            if (soundInterfaceArray[index] != null)
            {
                player = soundInterfaceArray[index].getPlayerP();
                if (player != null)
                {
                    player.close();
                    progressCanvas.addPortion(100, this.soundStrings.CLOSING_SOUND, index);
                }
            }
        }
        }
    }
}

