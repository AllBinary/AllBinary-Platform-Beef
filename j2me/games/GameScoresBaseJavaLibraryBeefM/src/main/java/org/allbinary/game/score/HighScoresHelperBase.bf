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

    public class HighScoresHelperBase : HighScoresHelperBaseInterface
    {
        public LogUtil logUtil;
        public HighScores[] highScoresArrayP;

        public this()
        {
            this.jfields_HighScoresHelperBase();
        }

        public void jfields_HighScoresHelperBase()
        {
            this.logUtil = LogUtil.getInstance();
            this.highScoresArrayP = LastFetchHighScoresFactory.getInstance().highScoresArray;
        }
    

        public virtual void setHighScoresArray(HighScores[] highScoresArrayP)
        {
        if (highScoresArrayP != null)
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(JR.toString(new StringMaker().append_(commonStrings.START).appendint(((int32)highScoresArrayP.Count))), this, "setHighScoresArray");
        }
        else
        {
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.START, this, "setHighScoresArray");
        }
        this.highScoresArrayP = highScoresArrayP;
        }
    

        public virtual HighScores getNextHighScores()
        {
        return NullHighScoresSingletonFactory.getInstance();
        }
    

        public virtual bool isAnyHighScores()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual void setSelectedHighScores(HighScores selectedHighScores)
        {
        }
    

        public virtual HighScores getSelectedHighScores()
        {
        return NullHighScoresSingletonFactory.getInstance();
        }
    

        public virtual HighScores[] getHighScoresArray()
        {
        return this.highScoresArrayP;
        }
    

        public virtual void selectHighScores()
        {
        }
    }
}

