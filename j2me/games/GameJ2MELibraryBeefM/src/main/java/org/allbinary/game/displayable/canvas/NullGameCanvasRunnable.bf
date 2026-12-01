// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class NullGameCanvasRunnable : GameCanvasRunnableInterface
    {
        public GameStateFactory gameStateFactory;
        public static NullGameCanvasRunnable NULL_GAME_CANVAS_RUNNABLE;

        static this()
        {
            NullGameCanvasRunnable.NULL_GAME_CANVAS_RUNNABLE = new NullGameCanvasRunnable();
        }

        public this()
        {
            this.jfields_NullGameCanvasRunnable();
        }

        public void jfields_NullGameCanvasRunnable()
        {
            this.gameStateFactory = GameStateFactory.getInstance();
        }
    

        public virtual String getTitle()
        {
        return StringUtil.getInstance().EMPTY_STRING;
        }
    

        public virtual bool isInitialized()
        {
        return false;
        }
    

        public virtual bool isPaused()
        {
        return false;
        }
    

        public virtual void unPause()
        {
        }
    

        public virtual void pause()
        {
        }
    

        public virtual bool isHighScoreSubmitted()
        {
        return false;
        }
    

        public virtual void setHighScoreSubmitted(bool highScoreSubmitted)
        {
        }
    

        public virtual void processGameOver()
        {
        }
    

        public virtual bool isGameOver()
        {
        return false;
        }
    

        public virtual void initCommands(CommandListener cmdListener)
        {
        }
    

        public virtual ABHashtable getCurrentStateHashtable()
        {
        return StdUtil.getInstance().NULL_TABLE;
        }
    

        public virtual ABHashtable getLoadStateHashtable()
        {
        return StdUtil.getInstance().NULL_TABLE;
        }
    

        public virtual void setLoadStateHashtable(ABHashtable hashtable)
        {
        }
    

        public virtual int32 getType()
        {
        return -1;
        }
    

        public virtual void setGameState(GameState gameState)
        {
        }
    

        public virtual GameState getGameState()
        {
        return this.gameStateFactory.NO_GAME_STATE;
        }
    

        public virtual void itemStateChanged(LcduiItem item)
        {
        }
    

        public virtual void paint(Graphics graphics)
        {
        }
    

        public virtual void paintThreed(Graphics graphics)
        {
        }
    

        public virtual bool isRunning()
        {
        return false;
        }
    

        public virtual void setRunning(bool isRunning)
        {
        }
    

        public virtual void setThread(Thread thread)
        {
        }
    

        public virtual void run()
        {
        }
    }
}

