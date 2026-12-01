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

    public class HighScoresHelper : HighScoresHelperBase
    {
        public CircularIndexUtil circularIndexUtil;
        public int32 lastIndex;

        public this()
        {
            this.jfields_HighScoresHelper();
        }

        public void jfields_HighScoresHelper()
        {
            this.circularIndexUtil = CircularIndexUtil.createInstanceAt(0, 0);
            this.lastIndex = -1;
        }
    

        public override void setHighScoresArray(HighScores[] highScoresArrayP)
        {
        base.setHighScoresArray(highScoresArrayP);
        this.circularIndexUtil.setSize(((int32)this.highScoresArrayP.Count));
        }
    

        public override HighScores getNextHighScores()
        {
        HighScores highScores = this.highScoresArrayP[this.circularIndexUtil.getIndex()];
        int32 index = 0;
        while (((highScores.getTotal() < 1) || (this.lastIndex == this.circularIndexUtil.getIndex())) && (index < ((int32)this.highScoresArrayP.Count)))
        {
            this.circularIndexUtil.next();
            highScores = this.highScoresArrayP[this.circularIndexUtil.getIndex()];
            index++;
        }
        this.lastIndex = this.circularIndexUtil.getIndex();
        return highScores;
        }
    

        public override bool isAnyHighScores()
        {
        if (((int32)this.highScoresArrayP.Count) < 1)
        {
            return false;
        }
        bool anyScores = false;
        HighScores highScores = null;
        for (int32 index = ((int32)this.highScoresArrayP.Count) - 1; index >= 0; index--)
        {
            highScores = this.highScoresArrayP[index];
            if (highScores.getTotal() > 0)
            {
                anyScores = true;
            }
        }
        return anyScores;
        }
    }
}

