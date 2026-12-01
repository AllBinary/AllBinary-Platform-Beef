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

    public class SaveHighScoreRunnable : Runnable
    {
        public ProgressCanvas progressCanvas;
        public bool isLast;
        public HighScoreTextBox textBox;

        public void jfields_SaveHighScoreRunnable()
        {
            this.progressCanvas = ProgressCanvasFactory.getInstance();
        }
    

        public this(bool isLast, HighScoreTextBox textBox)
        {
            this.jfields_SaveHighScoreRunnable();
        this.isLast = isLast;
        this.textBox = textBox;
        }
    

        public virtual void run()
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            if (this.isLast)
            {
                this.textBox.submit();
            }
            else
            {
                this.textBox.saveHighScore();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, "run", e);
            this.progressCanvas.end();
        }
        }
    }
}

