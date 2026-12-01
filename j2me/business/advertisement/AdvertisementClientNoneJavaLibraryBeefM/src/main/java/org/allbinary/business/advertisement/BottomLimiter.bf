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

    public class BottomLimiter
    {
        public int32 bottom;
        public int32 deltaY;
        public int32 lower;
        public int32 higher;
        public static BottomLimiter instance;

        static this()
        {
            BottomLimiter.instance = new BottomLimiter();
        }
    

        public static BottomLimiter getInstance()
        {
        return BottomLimiter.instance;
        }
    

        public this()
        {
        }
    

        public virtual void init(int32 lower, int32 higher)
        {
        this.lower = lower;
        this.higher = higher;
        }
    

        public virtual void update()
        {
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        GameAdState gameAdState = GameAdStateFactory.getInstance().getCurrentInstance();
        if (gameAdState.isShowingAt())
        {
            this.deltaY = this.higher;
        }
        else
        {
            this.deltaY = this.lower;
        }
        this.bottom = displayInfo.getLastHeight() - this.deltaY;
        }
    

        public virtual int32 getDeltaY()
        {
        return this.deltaY;
        }
    

        public virtual int32 getBottom()
        {
        return this.bottom;
        }
    }
}

