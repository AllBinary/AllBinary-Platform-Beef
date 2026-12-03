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

    public class BasicInputMappingHelpPaintable : HelpPaintable
    {
        public GameInputMapping[] gameInputMappingArray;
        public GameKey NONE;

        public void jfields_BasicInputMappingHelpPaintable()
        {
            this.NONE = GameKeyFactory.getInstance().NONE;
        }
    

        public this(GameInputMapping[] gameInputMappingArray, BasicColor basicColor) : base("Help Screen", BasicColorFactory.getInstance().BLACK, basicColor)
        {
            this.jfields_BasicInputMappingHelpPaintable();
        
        this.gameInputMappingArray = gameInputMappingArray;
        this.update(this.NONE, this.NONE);
        }
    

        public virtual void update(GameKey selectedGameKey, Input selectedInput)
        {
        PersistentInputMapping gameKeyMapping = PlatformInputMappingFactory.getInstance().getPersistentInputMappingInstance();
        String EQUAL = " = ";
        StringMaker stringMaker = new StringMaker();
        int32 size = ((int32)this.gameInputMappingArray.Count);
        String[] keyInfo = new String[size];
        GameInputMapping gameInputMapping = null;
        GameKey gameKey = null;
        BasicArrayList list = null;
        for (int32 index = 0; index < size; index++)
        {
            gameInputMapping = this.gameInputMappingArray[index];
            gameKey = gameInputMapping.getGameKey();
            list = gameKeyMapping.getInputMapping().getMappedInput(gameKey);
            stringMaker.delete_(0, stringMaker.length());
            keyInfo[index] = JR.toString(stringMaker.append_(gameInputMapping.getName()).append_(EQUAL).append_(this.get(list)));
        }
        base.setInputInfoP(keyInfo);
        }
    

        public String get(BasicArrayList keyList)
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        StringMaker stringBuffer = new StringMaker();
        String AND = "and ";
        Input key = null;
        int32 size = keyList.size();
        for (int32 index = 0; index < size; index++)
        {
            key = ((Input)(Object)(keyList.objectArray[index]));
            stringBuffer.append_(key.getName());
            if ((index + 1) < keyList.size())
            {
                if (keyList.size() == 2)
                {
                    stringBuffer.append_(commonSeps.SPACE).append_(AND);
                }
                else
                {
                    if ((index + 2) == keyList.size())
                    {
                        stringBuffer.append_(commonSeps.COMMA_SEP);
                        stringBuffer.append_(AND);
                    }
                    else
                    {
                        stringBuffer.append_(commonSeps.COMMA_SEP);
                    }
                }
            }
        }
        return JR.toString(stringBuffer);
        }
    }
}

