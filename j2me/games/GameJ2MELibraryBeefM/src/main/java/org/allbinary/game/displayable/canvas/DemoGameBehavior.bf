// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class DemoGameBehavior
    {
        public LogUtil logUtil;
        public static DemoGameBehavior instance;

        static this()
        {
            DemoGameBehavior.instance = new DemoGameBehavior();
        }

        public this()
        {
            this.jfields_DemoGameBehavior();
        }

        public void jfields_DemoGameBehavior()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static DemoGameBehavior getInstance()
        {
        return DemoGameBehavior.instance;
        }
    

        public virtual void init()
        {
        }
    

        public virtual void pause(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        }
    

        public virtual void unPause(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        }
    

        public virtual void updateTouch(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        }
    

        public virtual void updateScreenButtonPaintable(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        allBinaryGameCanvas.setTouchPaintableP(NullPaintable.getInstance());
        }
    

        public virtual void setGameState(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        }
    

        public virtual void removeAllGameKeyInputListeners(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        }
    

        public virtual void updateEndGameProcessor(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        }
    

        public virtual void buildGame(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        }
    

        public virtual void run(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(JR.toString(GameTypeFactory.getInstance().BOT), this, commonStrings.RUN);
        }
    

        public virtual void setHighScore(AbeClientInformationInterface abeClientInformation, AllBinaryGameCanvas allBinaryGameCanvas, String name, int64 score, bool autoSubmit, bool isLast)
        {
        }
    }
}

