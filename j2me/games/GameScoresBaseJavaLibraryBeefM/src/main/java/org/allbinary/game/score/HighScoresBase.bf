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

    public class HighScoresBase : HighScoresFactoryInterface
    {
        public CommonStrings commonStrings;

        public void jfields_HighScoresBase()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_HighScoresBase();
        }
    

        public virtual void fetchHighScores(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual void fetchHighScoresPreload(GameInfo gameInfo, HighScoresResultsListener highScoresResultsListener, bool preload)
        {
        { JR.Throw(new JRuntimeException()); return; }
        }
    

        public virtual HighScoresHelperBaseInterface createHighScoresHelper()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

