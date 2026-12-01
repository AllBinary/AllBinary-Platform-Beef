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

    public class GameMode
    {
        public String name;
        public static GameMode NONE;
        public static GameMode SERVER;
        public static GameMode CLIENT;

        static this()
        {
            GameMode.NONE = new GameMode(StringUtil.getInstance().NULL_STRING);
            GameMode.SERVER = new GameMode("Server");
            GameMode.CLIENT = new GameMode("Client");
        }

        public void jfields_GameMode()
        {
            this.name = StringUtil.getInstance().EMPTY_STRING;
        }
    

        public this(String name)
        {
            this.jfields_GameMode();
        this.setName(name);
        }
    

        public void setName(String name)
        {
        this.name = name;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public override String toString()
        {
        return this.getName();
        }
    }
}

