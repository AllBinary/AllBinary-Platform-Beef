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

    public class ScoreableAddOnlyForHud : Scoreable
    {
        public ScoreHudWidget scoreHudWidget;
    

        public this(ScoreHudWidget scoreVectorGraphic) : base(0)
        {
        
        this.scoreHudWidget = scoreVectorGraphic;
        this.getScoreHudWidget().set(0);
        }
    

        public override void removePoints(int32 points)
        {
        }
    

        public override void addPoints(int32 points)
        {
        base.addPoints(points);
        this.getScoreHudWidget().add(points);
        }
    

        public virtual ScoreHudWidget getScoreHudWidget()
        {
        return this.scoreHudWidget;
        }
    }
}

