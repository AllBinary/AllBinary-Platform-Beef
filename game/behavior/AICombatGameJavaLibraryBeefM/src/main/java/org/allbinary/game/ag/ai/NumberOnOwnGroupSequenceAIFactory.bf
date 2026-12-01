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

    public class NumberOnOwnGroupSequenceAIFactory
    {
        public LogUtil logUtil;

        public this()
        {
            this.jfields_NumberOnOwnGroupSequenceAIFactory();
        }

        public void jfields_NumberOnOwnGroupSequenceAIFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public virtual ArtificialIntelligenceInterface getInstance(ABHashtable hashtable, ArtificialIntelligenceInterface[] artificialIntelligenceInterface, AllBinaryLayer ownerLayerInterface, GameInput gameInput)
        {
        Object[] integerArray = NumberInSameGroupSequence.getInstance().NUMBER_ON_SAME_TEAM_SEQUENCE;
        BasicArrayList list = new BasicArrayListD();
        for (int32 index = 0; index < ((int32)integerArray.Count); index++)
        {
            Object integerCanBeNull = hashtable.get(((Object)(integerArray[index])));
            if (integerCanBeNull == null)
            {
                break;
            }
            list.add(integerCanBeNull);
        }
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Total AI Properties: ");
        stringBuffer.appendint(list.size());
        stringBuffer.append_(" == Total AI: ");
        stringBuffer.appendint(((int32)artificialIntelligenceInterface.Count));
        stringBuffer.append_(" + 1");
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(JR.toString(stringBuffer), this, commonStrings.GET_INSTANCE);
        if ((((int32)artificialIntelligenceInterface.Count) - 1) > list.size())
        {
            { JR.Throw(new JException("Not enough AI properties.")); return default; }
        }
        if ((((int32)artificialIntelligenceInterface.Count) - 1) < list.size())
        {
            { JR.Throw(new JException("Too Many AI properties.")); return default; }
        }
        Object[] numberOnSameTeam = new Object[list.size()];
        for (int32 index = 0; index < ((int32)numberOnSameTeam.Count); index++)
        {
            numberOnSameTeam[index] = ((Object)(list.objectArray[index]));
        }
        return new NumberOnOwnGroupSequenceAI(numberOnSameTeam, artificialIntelligenceInterface, ownerLayerInterface, gameInput);
        }
    }
}

