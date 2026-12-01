// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class TextChangeListener
    {
        public static TextChangeListener instance;

        static this()
        {
            TextChangeListener.instance = new TextChangeListener();
        }

        public this()
        {
        }
    

        public static TextChangeListener getInstance()
        {
        return TextChangeListener.instance;
        }
    

        public virtual void onMeasure()
        {
        }
    }
}

