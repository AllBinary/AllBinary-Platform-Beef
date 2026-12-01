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

    public class GameGlobalsFactory
    {
        public bool newCanvas;
        public int64 newDisplaybleTime;
        public GPoint point;
        public static GameGlobalsFactory instance;

        static this()
        {
            GameGlobalsFactory.instance = new GameGlobalsFactory();
        }

        public this()
        {
            this.jfields_GameGlobalsFactory();
        }

        public void jfields_GameGlobalsFactory()
        {
            this.newCanvas = true;
            this.newDisplaybleTime = ((int64)(JInteger.MIN_VALUE));
            this.point = PointFactory.getInstance().ZERO_ZERO;
        }
    

        public static GameGlobalsFactory getInstance()
        {
        return GameGlobalsFactory.instance;
        }
    }
}

