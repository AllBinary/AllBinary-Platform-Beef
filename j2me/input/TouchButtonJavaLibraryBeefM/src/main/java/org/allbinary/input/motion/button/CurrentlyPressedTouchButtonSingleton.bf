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

    public class CurrentlyPressedTouchButtonSingleton
    {
        public BasicArrayList list;
        public static CurrentlyPressedTouchButtonSingleton instance;

        static this()
        {
            CurrentlyPressedTouchButtonSingleton.instance = new CurrentlyPressedTouchButtonSingleton();
        }

        public void jfields_CurrentlyPressedTouchButtonSingleton()
        {
            this.list = new BasicArrayListD();
        }
    

        public static CurrentlyPressedTouchButtonSingleton getInstance()
        {
        return CurrentlyPressedTouchButtonSingleton.instance;
        }
    

        public this()
        {
            this.jfields_CurrentlyPressedTouchButtonSingleton();
        }
    

        public virtual int32 size()
        {
        return this.list.size();
        }
    

        public virtual TouchButtonInput removeAt(int32 index)
        {
        return ((TouchButtonInput)(Object)(this.list.removeAt(index)));
        }
    

        public virtual bool remove(TouchButtonInput touchButtonInput)
        {
        return this.list.remove(touchButtonInput);
        }
    

        public virtual TouchButtonInput get(int32 index)
        {
        return ((TouchButtonInput)(Object)(this.list.objectArray[index]));
        }
    

        public virtual bool contains(TouchButtonInput touchButtonInput)
        {
        return this.list.contains(touchButtonInput);
        }
    

        public virtual void add(TouchButtonInput touchButtonInput)
        {
        this.list.add(touchButtonInput);
        }
    }
}

