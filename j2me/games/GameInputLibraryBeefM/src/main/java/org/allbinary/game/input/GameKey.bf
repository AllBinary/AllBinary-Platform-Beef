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

    public class GameKey : Input
    {
        public static GameKey NULL_GAME_KEY;

        static this()
        {
            GameKey.NULL_GAME_KEY = new GameKey(-1, StringUtil.getInstance().NULL_STRING);
        }
    

        public this(int32 key, String name) : base(key, name)
        {
        
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_("GameKey ").append_(base.toString()));
        }
    }
}

