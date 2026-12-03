// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2007 AllBinary 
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

    public class TouchButtonsListBuilder : BaseTouchInput
    {
        public BasicArrayList baseTouchInputList;

        public this()
        {
            this.jfields_TouchButtonsListBuilder();
        }

        public void jfields_TouchButtonsListBuilder()
        {
            this.baseTouchInputList = new BasicArrayListD();
        }
    

        public virtual void addList(BasicArrayList list)
        {
        int32 size = this.baseTouchInputList.size();
        BaseTouchInput baseTouchInput = null;
        for (int32 index = 0; index < size; index++)
        {
            baseTouchInput = ((BaseTouchInput)(Object)(this.baseTouchInputList.get(index)));
            list.addAllList(baseTouchInput.getList());
        }
        }
    

        public virtual void add(BaseTouchInput baseTouchInput)
        {
        this.baseTouchInputList.add(baseTouchInput);
        }
    }
}

