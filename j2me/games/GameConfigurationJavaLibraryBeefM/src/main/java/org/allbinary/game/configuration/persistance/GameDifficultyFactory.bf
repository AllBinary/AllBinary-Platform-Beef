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

    public class GameDifficultyFactory
    {
        public int32 level;
        public static GameDifficultyFactory instance;

        static this()
        {
            GameDifficultyFactory.instance = new GameDifficultyFactory();
        }

        public this()
        {
            this.jfields_GameDifficultyFactory();
        }

        public void jfields_GameDifficultyFactory()
        {
            this.level = 0;
        }
    

        public static GameDifficultyFactory getInstance()
        {
        return GameDifficultyFactory.instance;
        }
    

        public virtual void setLevel(int32 level)
        {
        this.level = level;
        }
    

        public virtual int32 getLevel()
        {
        return this.level;
        }
    }
}

