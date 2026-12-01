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

    public class CheatGameInputProcessor : PlayerGameInput
    {
        public String PROCESS_GAME;
        public AllBinaryGameCanvas gameCanvas;
        public GameKeyFactory gameKeyFactory;
        public static SpecialGameInputInterface inputProcessor;

        static this()
        {
            CheatGameInputProcessor.inputProcessor = SpecialGameInputFactory.NO_SPECIAL_GAME_INPUT;
        }

        public void jfields_CheatGameInputProcessor()
        {
            this.PROCESS_GAME = "processGame";
            this.gameKeyFactory = GameKeyFactory.getInstance();
        }
    

        public this(AllBinaryGameCanvas gameCanvas) : base(new BasicArrayListD(), new BasicArrayListD(), -1)
        {
            this.jfields_CheatGameInputProcessor();
        
        this.gameCanvas = gameCanvas;
        }
    

        public override void update()
        {
        {
            AllBinaryGameLayerManager gameLayerManager = this.gameCanvas.getLayerManager();
            BasicArrayList list = this.getGameKeyEventList();
            int32 size = list.size();
            for (int32 index = 0; index < size; index++)
            {
                Object anyType = list.objectArray[index];
                int32 key = GameKeyEventUtil.getKey(anyType);
                if (key == this.gameKeyFactory.LEVEL_DOWN.getId())
                {
                    CheatGameInputProcessor.inputProcessor.strafeLeft();
                    break;
                }
                else if (key == this.gameKeyFactory.LEVEL_UP.getId())
                {
                    CheatGameInputProcessor.inputProcessor.strafeRight();
                    break;
                }
                if (key == this.gameKeyFactory.LEFT.getId())
                {
                    CheatGameInputProcessor.inputProcessor.left();
                    break;
                }
                else if (key == this.gameKeyFactory.RIGHT.getId())
                {
                    CheatGameInputProcessor.inputProcessor.right();
                    break;
                }
                else if (key == this.gameKeyFactory.UP.getId())
                {
                    CheatGameInputProcessor.inputProcessor.up();
                    break;
                }
                else if (key == this.gameKeyFactory.DOWN.getId())
                {
                    CheatGameInputProcessor.inputProcessor.down();
                    break;
                }
                else if (key == this.gameKeyFactory.KEY_NUM1.getId())
                {
                    CheatGameInputProcessor.inputProcessor.special1(gameLayerManager, GameKeyEvent.NONE);
                    break;
                }
                else if (key == this.gameKeyFactory.KEY_NUM3.getId())
                {
                    CheatGameInputProcessor.inputProcessor.special2(gameLayerManager, GameKeyEvent.NONE);
                    break;
                }
            }
            list.clear();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
        }
        }
    }
}

