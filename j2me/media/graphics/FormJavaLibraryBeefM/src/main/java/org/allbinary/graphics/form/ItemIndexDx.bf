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

    public class ItemIndexDx
    {
        public static ItemIndexDx instance;

        static this()
        {
            ItemIndexDx.instance = new ItemIndexDx();
        }

        public this()
        {
        }
    

        public static ItemIndexDx getInstance()
        {
        return ItemIndexDx.instance;
        }
    

        public virtual int32 getDx(int32 index, ABCustomItem item, int32 dx, int32 dy)
        {
        return 0;
        }
    }
}

