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

    public class GameSkill
    {
        public GameSkillType gameSkillType;
        public String extra;
        public int32 time;
        public BasicArrayList vector;
        public String GAME_SKILL_LABEL;
        public String EXTRA_LABEL;
        public String TIME_LABEL;
        public static HashMap hashMap;

        static this()
        {
            GameSkill.hashMap = StdUtil.getInstance().createHashMap();
        }

        public void jfields_GameSkill()
        {
            this.GAME_SKILL_LABEL = "GameSkill: ";
            this.EXTRA_LABEL = "Extra: ";
            this.TIME_LABEL = "Time: ";
        }
    

        public this(GameSkillType gameSkillType, String extra, int32 time)
        {
            this.jfields_GameSkill();
        this.setGameSkillType(gameSkillType);
        this.setExtra(extra);
        this.setTime(time);
        this.vector = new BasicArrayListD();
        GameSkill.hashMap.put(JR.toString(new StringMaker().append_(this.getGameSkillType().getName()).append_(CommonSeps.getInstance().SPACE).append_(extra)), this);
        }
    

        public virtual GameSkillType getGameSkillType()
        {
        return this.gameSkillType;
        }
    

        public virtual void setGameSkillType(GameSkillType gameSkillType)
        {
        this.gameSkillType = gameSkillType;
        }
    

        public virtual String getExtra()
        {
        return this.extra;
        }
    

        public virtual void setExtra(String extra)
        {
        this.extra = extra;
        }
    

        public virtual int32 getTime()
        {
        return this.time;
        }
    

        public virtual void setTime(int32 time)
        {
        this.time = time;
        }
    

        public virtual void addProperty(GameSkillPropertyInterface gameSkillPropertyInterface)
        {
        this.vector.add(gameSkillPropertyInterface);
        }
    

        public virtual BasicArrayList getProperties()
        {
        return this.vector;
        }
    

        public static GameSkill getInstance(GameSkillType gameSkillType, String extra)
        {
        return ((GameSkill)(Object)(GameSkill.hashMap.get(JR.toString(new StringMaker().append_(gameSkillType.getName()).append_(CommonSeps.getInstance().SPACE).append_(extra)))));
        }
    

        public override String toString()
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.GAME_SKILL_LABEL);
        stringBuffer.append_(JR.toString(this.getGameSkillType()));
        stringBuffer.append_(commonSeps.SPACE);
        stringBuffer.append_(this.EXTRA_LABEL);
        stringBuffer.append_(this.getExtra());
        stringBuffer.append_(commonSeps.SPACE);
        stringBuffer.append_(this.TIME_LABEL);
        stringBuffer.appendlong(this.getTime());
        return JR.toString(stringBuffer);
        }
    }
}

