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

    public class HighScoresHelper2 : HighScoresHelperBase
    {
        public CircularIndexUtil circularIndexUtil;
        public HighScores selectedHighScores;

        public this()
        {
            this.jfields_HighScoresHelper2();
        }

        public void jfields_HighScoresHelper2()
        {
            this.circularIndexUtil = CircularIndexUtil.createInstanceAt(0, 0);
            this.selectedHighScores = NullHighScoresSingletonFactory.getInstance();
        }
    

        public override void setSelectedHighScores(HighScores selectedHighScores)
        {
        this.selectedHighScores = selectedHighScores;
        }
    

        public override HighScores getSelectedHighScores()
        {
        return this.selectedHighScores;
        }
    

        public override void setHighScoresArray(HighScores[] highScoresArrayP)
        {
        base.setHighScoresArray(highScoresArrayP);
        this.circularIndexUtil.setSize(((int32)this.highScoresArrayP.Count));
        this.selectHighScores();
        }
    

        public override void selectHighScores()
        {
        if (((int32)this.highScoresArrayP.Count) == 0)
        {
            this.setSelectedHighScores(NullHighScoresSingletonFactory.getInstance());
            return;
        }
        this.circularIndexUtil.next();
        HighScores highScores = this.highScoresArrayP[this.circularIndexUtil.getIndex()];
        int32 index = 0;
        while ((highScores.getTotal() < 1) && (index < ((int32)this.highScoresArrayP.Count)))
        {
            highScores = this.highScoresArrayP[this.circularIndexUtil.next()];
            index++;
        }
        this.setSelectedHighScores(highScores);
        }
    }
}

