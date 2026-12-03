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

    public class GameInput
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BasicArrayList gameKeyEventList;
        public BasicArrayList removalGameKeyEventList;
        public bool isRemoveDuplicateKeyPresses;

        public void jfields_GameInput()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(BasicArrayList gameKeyEventList, BasicArrayList removalGameKeyEventList)
        {
            this.jfields_GameInput();
        this.gameKeyEventList = gameKeyEventList;
        this.removalGameKeyEventList = removalGameKeyEventList;
        this.isRemoveDuplicateKeyPresses = Features.getInstance().isFeature(InputFeatureFactory.getInstance().REMOVE_DUPLICATE_KEY_PRESSES);
        }
    

        public virtual void add(GameKeyEvent gameKeyEvent)
        {
        if (this.isRemoveDuplicateKeyPresses && this.gameKeyEventList.contains(gameKeyEvent))
        {
            return;
        }
        if (gameKeyEvent != null)
        {
            this.gameKeyEventList.add(gameKeyEvent);
        }
        else
        {
            this.logUtil.putF("Danger Passed Null GameKeyEvent", this, this.commonStrings.ADD);
        }
        }
    

        public virtual void addForRemoval(GameKeyEvent gameKeyEvent)
        {
        this.removalGameKeyEventList.add(gameKeyEvent);
        }
    

        public virtual bool isForRemoval(GameKeyEvent gameKeyEvent)
        {
        return this.removalGameKeyEventList.contains(gameKeyEvent);
        }
    

        public virtual void clear()
        {
        this.gameKeyEventList.clear();
        }
    

        public virtual void removeNonAIInputGameKeyEvents()
        {
        BasicArrayList list = this.gameKeyEventList;
        GameKeyEvent gameKeyEvent = null;
        for (int32 index = list.size(); (--index) >= 0; )
        {
            gameKeyEvent = ((GameKeyEvent)(Object)(list.objectArray[index]));
            if (gameKeyEvent.getSourceId() != 1)
            {
                list.removeAt(index);
            }
        }
        }
    

        public virtual void update()
        {
        BasicArrayList removeList = this.removalGameKeyEventList;
        BasicArrayList list = this.gameKeyEventList;
        int32 size = removeList.size();
        for (int32 index = 0; index < size; index++)
        {
            Object anyType = removeList.objectArray[index];
            for (int32 index2 = list.size(); (--index2) >= 0; )
            {
                if (JR.same(list.objectArray[index2], anyType))
                {
                    list.removeAt(index2);
                }
            }
        }
        removeList.clear();
        }
    

        public virtual BasicArrayList getRemovalGameKeyEventList()
        {
        return this.removalGameKeyEventList;
        }
    

        public virtual BasicArrayList getGameKeyEventList()
        {
        return this.gameKeyEventList;
        }
    }
}

