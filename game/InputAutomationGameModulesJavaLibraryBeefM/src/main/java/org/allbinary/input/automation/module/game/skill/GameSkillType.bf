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

    public class GameSkillType
    {
        public String SPELL_GAME_SKILL_TYPE;
        public String name;
        public static GameSkillType MANA;
        public static GameSkillType REPLENISH;
        public static GameSkillType TIMED;
        public static GameSkillType ATTACK;
        public static GameSkillType TRANSPORT;

        static this()
        {
            GameSkillType.MANA = new GameSkillType("Mana");
            GameSkillType.REPLENISH = new GameSkillType("Replenish");
            GameSkillType.TIMED = new GameSkillType("Timed");
            GameSkillType.ATTACK = new GameSkillType("Attack");
            GameSkillType.TRANSPORT = new GameSkillType("Transport");
        }

        public void jfields_GameSkillType()
        {
            this.SPELL_GAME_SKILL_TYPE = "SpellGameSkillType: ";
        }
    

        public this(String name)
        {
            this.jfields_GameSkillType();
        this.setName(name);
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public override String toString()
        {
        return JR.cat(JR.str(this.SPELL_GAME_SKILL_TYPE), JR.str(this.getName()));
        }
    }
}

