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

    public class HighScore
    {
        public int32 id;
        public String name;
        public GameInfo gameInfo;
        public int64 score;
        public String scoreString;
    

        public this(int32 id, String name, GameInfo gameInfo, int64 score)
        {
        this.id = id;
        this.name = name;
        this.gameInfo = gameInfo;
        this.score = score;
        this.scoreString = JLong.toString(this.score);
        }
    

        public virtual int32 getId()
        {
        return this.id;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual int64 getScore()
        {
        return this.score;
        }
    

        public virtual int8[] getAsBytes()
        {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        DataOutputStream outputStream = new DataOutputStream(byteArrayOutputStream);
        outputStream.writeUTF(this.getName());
        outputStream.writeLong(this.getScore());
        return byteArrayOutputStream.toByteArray();
        }
    

        public virtual GameInfo getGameInfo()
        {
        return this.gameInfo;
        }
    

        public virtual String getScoreString()
        {
        return this.scoreString;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public override String toString()
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        return JR.toString(new StringMaker().append_(this.name).append_(commonSeps.COLON).appendlong(this.score).append_(commonSeps.FORWARD_SLASH).append_(this.scoreString));
        }
    }
}

