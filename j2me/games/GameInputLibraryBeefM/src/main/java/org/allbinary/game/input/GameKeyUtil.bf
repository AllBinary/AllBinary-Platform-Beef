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

    public class GameKeyUtil
    {
        public static GameKeyUtil instance;

        static this()
        {
            GameKeyUtil.instance = new GameKeyUtil();
        }

        public this()
        {
        }
    

        public virtual bool isDirectionKey(int32 key)
        {
        if ((((key == Canvas.UP) || (key == Canvas.DOWN)) || (key == Canvas.LEFT)) || (key == Canvas.RIGHT))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public static GameKeyUtil getInstance()
        {
        return GameKeyUtil.instance;
        }
    }
}

