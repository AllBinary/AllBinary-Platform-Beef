// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class GameTickDisplayInfoSingleton
    {
        public DisplayInfoSingleton displayInfoSingleton;
        public int32 lastWidth;
        public int32 lastHeight;
        public int32 lastHalfWidth;
        public int32 lastHalfHeight;
        public static GameTickDisplayInfoSingleton instance;

        static this()
        {
            GameTickDisplayInfoSingleton.instance = new GameTickDisplayInfoSingleton();
        }

        public this()
        {
            this.jfields_GameTickDisplayInfoSingleton();
        }

        public void jfields_GameTickDisplayInfoSingleton()
        {
            this.displayInfoSingleton = DisplayInfoSingleton.getInstance();
            this.lastWidth = this.displayInfoSingleton.getLastWidth();
            this.lastHeight = this.displayInfoSingleton.getLastHeight();
            this.lastHalfWidth = this.displayInfoSingleton.getLastHalfWidth();
            this.lastHalfHeight = this.displayInfoSingleton.getLastHalfHeight();
        }
    

        public static GameTickDisplayInfoSingleton getInstance()
        {
        return GameTickDisplayInfoSingleton.instance;
        }
    

        public virtual void update()
        {
        this.lastWidth = this.displayInfoSingleton.getLastWidth();
        this.lastHeight = this.displayInfoSingleton.getLastHeight();
        this.lastHalfWidth = this.displayInfoSingleton.getLastHalfWidth();
        this.lastHalfHeight = this.displayInfoSingleton.getLastHalfHeight();
        }
    

        public virtual int32 getLastWidth()
        {
        return this.lastWidth;
        }
    

        public virtual int32 getLastHeight()
        {
        return this.lastHeight;
        }
    

        public virtual int32 getLastHalfWidth()
        {
        return this.lastHalfWidth;
        }
    

        public virtual int32 getLastHalfHeight()
        {
        return this.lastHalfHeight;
        }
    }
}

