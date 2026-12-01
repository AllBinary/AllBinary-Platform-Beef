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

    public class Scoreable : ScoreableInterface
    {
        public int32 points;
        public static Object ID;

        static this()
        {
            Scoreable.ID = SmallIntegerSingletonFactory.getInstance().getAt(3);
        }
    

        public this(int32 points)
        {
        this.points = points;
        }
    

        public virtual void addPoints(int32 points)
        {
        this.points += points;
        }
    

        public virtual void removePoints(int32 points)
        {
        this.points -= points;
        }
    

        public virtual void setPoints(int32 points)
        {
        this.points = points;
        }
    

        public virtual int32 getPoints()
        {
        return this.points;
        }
    }
}

