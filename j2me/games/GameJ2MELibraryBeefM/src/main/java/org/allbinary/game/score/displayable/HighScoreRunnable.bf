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

    public class HighScoreRunnable : ARunnable
    {
        public HighScoresCanvas highScoresCanvas;
    

        public this(HighScoresCanvas highScoresCanvas)
        {
        this.highScoresCanvas = highScoresCanvas;
        }
    

        public override void run()
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        LogUtil logUtil = LogUtil.getInstance();
        HighScoresCanvas highScoresCanvas = this.highScoresCanvas;
        {
            bool isHTML = J2MEUtil.isHTML();
            if (!(isHTML))
            {
                while (!(highScoresCanvas.hasPainted))
                {
                }
                highScoresCanvas.hasPainted = false;
            }
            StringMaker stringMaker = new StringMaker();
            ABSystemWrapper systemWrapper = ABSystemWrapper.getInstance();
            int64 currentTimeMillis = systemWrapper.currentTimeMillis();
            logUtil.putF(JR.toString(stringMaker.append_("HighScoresCanvas - Request repaint to be sure: ").appendlong(currentTimeMillis)), this, commonStrings.RUN);
            highScoresCanvas.repaintBehavior.onChangeRepaint(highScoresCanvas);
            if (!(isHTML))
            {
                while (!(highScoresCanvas.hasPainted))
                {
                }
            }
            stringMaker.delete_(0, stringMaker.length());
            logUtil.putF(JR.toString(stringMaker.append_("HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: ").appendlong(currentTimeMillis)), this, commonStrings.RUN);
            highScoresCanvas.executeUpdate();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
        }
        }
    }
}

