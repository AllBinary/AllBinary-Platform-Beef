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

    public class GameInputProcessorComposite : PlayerGameInput
    {
        public String name;
        public GameInputProcessorInterface gameInputProcessorInterface;
        public String NAME_LABEL;

        public void jfields_GameInputProcessorComposite()
        {
            this.NAME_LABEL = " GameInputProcessorInterface: ";
        }
    

        public this(String name, GameInputProcessorInterface gameInputProcessorInterface) : base(new BasicArrayListD(), new BasicArrayListD(), -1)
        {
            this.jfields_GameInputProcessorComposite();
        
        this.name = name;
        this.gameInputProcessorInterface = gameInputProcessorInterface;
        }
    

        public override void update()
        {
        {
            BasicArrayList list = this.getGameKeyEventList();
            this.gameInputProcessorInterface.onInput(list);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
        }
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_(base.toString()).append_(this.NAME_LABEL).append_(this.name));
        }
    }
}

