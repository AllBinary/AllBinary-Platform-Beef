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

    public class Life : LifeInterface
    {
        public int16 lives;
        public int16 startLives;
        public int16 maxlives;
        public static Life NO_LIFE;

        static this()
        {
            Life.NO_LIFE = Life.createLife();
        }
    

        public static Life createLife()
        {
        {
            return new Life(((int16)(0)), ((int16)(0)));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(new JRuntimeException()); return default; }
        }
        }
    

        public this(int16 lives, int16 maxlives)
        {
        this.maxlives = maxlives;
        if (lives > this.maxlives)
        {
            { JR.Throw(new JException("To Many Lives")); return; }
        }
        this.lives = lives;
        this.startLives = lives;
        }
    

        public virtual int16 get()
        {
        return this.lives;
        }
    

        public virtual void set(int16 lives)
        {
        this.lives = lives;
        }
    

        public virtual void reset()
        {
        this.lives = this.startLives;
        }
    

        public virtual void add(int16 lives)
        {
        if (!(this.reachedLimit()))
        {
            if ((this.lives + lives) <= this.getMaxlives())
            {
                this.lives = ((int16)((this.lives + lives)));
            }
            else
            {
                this.lives = this.getMaxlives();
            }
        }
        }
    

        public virtual bool isAlive()
        {
        if (this.lives <= 0)
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    

        public virtual int16 getMaxlives()
        {
        return this.maxlives;
        }
    

        public bool reachedLimit()
        {
        if ((this.lives > this.maxlives) || (this.lives < 0))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void deaths(int16 lives)
        {
        if (!(this.reachedLimit()))
        {
            if ((this.lives - lives) >= 0)
            {
                this.lives = ((int16)((this.lives - lives)));
            }
            else
            {
                this.lives = 0;
            }
        }
        }
    

        public virtual int16 getStartLives()
        {
        return this.startLives;
        }
    

        public virtual void setStartLives(int16 startLives)
        {
        this.startLives = startLives;
        }
    }
}

