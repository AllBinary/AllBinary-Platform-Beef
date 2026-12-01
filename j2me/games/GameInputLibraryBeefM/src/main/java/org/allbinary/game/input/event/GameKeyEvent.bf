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

    public class GameKeyEvent : AllBinaryEventObject
    {
        public int32 sourceId;
        public bool repeated;
        public int32 key;
        public int32 gameActionKey;
        public int32 originalKey;
        public static GameKeyEvent NONE;

        static this()
        {
            GameKeyEvent.NONE = new GameKeyEvent(NullUtil.getInstance().NULL_OBJECT, -1, -1, -1, -1, false);
        }
    

        public static GameKeyEvent createEvent(Object anyType, int32 sourceId, int32 key)
        {
        return new GameKeyEvent(anyType, sourceId, 0, 0, key, false);
        }
    

        public this(Object anyType, int32 sourceId, int32 originalKey, int32 gameActionKey, int32 key, bool repeated) : base(anyType)
        {
        
        this.sourceId = sourceId;
        this.setOriginalKey(originalKey);
        this.key = key;
        this.setGameActionKey(gameActionKey);
        this.setRepeatEvents(repeated);
        }
    

        public virtual void init(Object anyType)
        {
        this.setSource(anyType);
        }
    

        public void setRepeatEvents(bool repeated)
        {
        this.repeated = repeated;
        }
    

        public virtual bool hasRepeatEvents()
        {
        return this.repeated;
        }
    

        public virtual int32 getKey()
        {
        return this.key;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("\nKey: ");
        stringBuffer.appendint(this.getKey());
        return JR.toString(stringBuffer);
        }
    

        public virtual int32 getOriginalKey()
        {
        return this.originalKey;
        }
    

        public virtual void setOriginalKey(int32 originalKey)
        {
        this.originalKey = originalKey;
        }
    

        public virtual int32 getGameActionKey()
        {
        return this.gameActionKey;
        }
    

        public virtual void setGameActionKey(int32 gameActionKey)
        {
        this.gameActionKey = gameActionKey;
        }
    

        public virtual int32 getSourceId()
        {
        return this.sourceId;
        }
    }
}

