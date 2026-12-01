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

    public class StdUtil
    {
        public ABVector EMPTY_VECTOR;
        public ABHashtable NULL_TABLE;
        public ABHashMap NULL_MAP;
        public static StdUtil instance;

        static this()
        {
            StdUtil.instance = new StdUtil();
        }

        public this()
        {
            this.jfields_StdUtil();
        }

        public void jfields_StdUtil()
        {
            this.EMPTY_VECTOR = this.createVector();
            this.NULL_TABLE = this.createHashtable();
            this.NULL_MAP = this.createHashMap();
        }
    

        public static StdUtil getInstance()
        {
        return StdUtil.instance;
        }
    

        public ABStack createStack()
        {
        return new ABStack();
        }
    

        public ABVector createVector()
        {
        return new ABVector();
        }
    

        public ABHashtable createHashtable()
        {
        return new ABHashtable();
        }
    

        public ABHashMap createHashMap()
        {
        return new ABHashMap();
        }
    }
}

