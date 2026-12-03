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

    public class AllBinaryGameLayerManager : AllBinaryLayerManager
    {
        public BasicColor backgroundBasicColor;
        public BasicColor foregroundBasicColor;
        public GameInfo gameInfo;
        public PlayerGameInputCompositeInterface playerGameInputCompositeInterface;
        public static Object NULL_ALLBINARY_LAYER_MANAGER;
        public static Object ID;

        static this()
        {
            AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER = NullUtil.getInstance().NULL_OBJECT;
            AllBinaryGameLayerManager.ID = SmallIntegerSingletonFactory.getInstance().getAt(22);
        }

        public void jfields_AllBinaryGameLayerManager()
        {
            this.playerGameInputCompositeInterface = NullPlayerGameInputComposite.NULL_PLAYER_GAME_INPUT_COMPOSITE;
        }
    

        public static AllBinaryGameLayerManager getNullInstance()
        {
        if (JR.same(AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER, NullUtil.getInstance().NULL_OBJECT))
        {
            AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER = new AllBinaryGameLayerManager(BasicColorFactory.getInstance().BLACK, BasicColorFactory.getInstance().WHITE, GameInfo.NONE);
        }
        return ((AllBinaryGameLayerManager)(Object)(AllBinaryGameLayerManager.NULL_ALLBINARY_LAYER_MANAGER));
        }
    

        public this(BasicColor backgroundBasicColor, BasicColor foregroundBasicColor, GameInfo gameInfo)
        {
            this.jfields_AllBinaryGameLayerManager();
        this.backgroundBasicColor = backgroundBasicColor;
        this.foregroundBasicColor = foregroundBasicColor;
        ItemColorFactory itemColorFactory = ItemColorFactory.getInstance();
        itemColorFactory.INVERT_PAINT = this.backgroundBasicColor.intValue();
        itemColorFactory.PAINT = this.foregroundBasicColor.intValue();
        this.gameInfo = gameInfo;
        }
    

        public virtual AllBinaryLayerManager getLayerManager()
        {
        return this;
        }
    

        public virtual void init()
        {
        }
    

        public virtual BasicColor getBackgroundBasicColor()
        {
        return this.backgroundBasicColor;
        }
    

        public virtual void setBackgroundBasicColor(BasicColor backgroundBasicColor)
        {
        this.backgroundBasicColor = backgroundBasicColor;
        ItemColorFactory.getInstance().INVERT_PAINT = this.backgroundBasicColor.intValue();
        }
    

        public virtual BasicColor getForegroundBasicColor()
        {
        return this.foregroundBasicColor;
        }
    

        public virtual void setForegroundBasicColor(BasicColor foregroundBasicColor)
        {
        this.foregroundBasicColor = foregroundBasicColor;
        ItemColorFactory.getInstance().PAINT = this.foregroundBasicColor.intValue();
        }
    

        public virtual GameInfo getGameInfo()
        {
        return this.gameInfo;
        }
    

        public virtual void setGameInfo(GameInfo gameInfo)
        {
        this.gameInfo = gameInfo;
        }
    

        public virtual void setLayerProcessorList(BasicArrayList list)
        {
        LayerProcessor[] layerProcessorInterfaceArray = new LayerProcessor[list.size()];
        int32 size = ((int32)layerProcessorInterfaceArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            layerProcessorInterfaceArray[index] = ((LayerProcessor)(Object)(list.objectArray[index]));
        }
        this.setLayerProcessorArray(layerProcessorInterfaceArray);
        }
    

        public virtual void setPlayerGameInputCompositeInterface(PlayerGameInputCompositeInterface playerGameInputCompositeInterface)
        {
        this.playerGameInputCompositeInterface = playerGameInputCompositeInterface;
        }
    

        public virtual PlayerGameInputCompositeInterface getPlayerGameInputCompositeInterface()
        {
        return this.playerGameInputCompositeInterface;
        }
    }
}

