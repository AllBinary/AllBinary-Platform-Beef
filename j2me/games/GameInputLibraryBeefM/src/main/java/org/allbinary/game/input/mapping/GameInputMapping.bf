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

    public class GameInputMapping
    {
        public String name;
        public GameKey gameKey;

        public void jfields_GameInputMapping()
        {
            this.name = StringUtil.getInstance().EMPTY_STRING;
            this.gameKey = GameKey.NULL_GAME_KEY;
        }
    

        public this(String name, GameKey gameKey)
        {
            this.jfields_GameInputMapping();
        this.setName(name);
        this.setGameKey(gameKey);
        }
    

        public void setGameKey(GameKey gameKey)
        {
        this.gameKey = gameKey;
        }
    

        public virtual GameKey getGameKey()
        {
        return this.gameKey;
        }
    

        public void setName(String name)
        {
        this.name = name;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    }
}

