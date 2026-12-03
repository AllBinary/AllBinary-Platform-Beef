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

    public class KeyValueFactory
    {
        public ABHashtable MAP;
        public static KeyValueFactory instance;

        static this()
        {
            KeyValueFactory.instance = new KeyValueFactory();
        }

        public this()
        {
            this.jfields_KeyValueFactory();
        }

        public void jfields_KeyValueFactory()
        {
            this.MAP = StdUtil.getInstance().createHashtable();
        }
    

        public static KeyValueFactory getInstance()
        {
        return KeyValueFactory.instance;
        }
    

        public virtual String get(String key)
        {
        if (!(this.MAP.containsKey(((Object)(key)))))
        {
            return key;
        }
        return ((String)(Object)(this.MAP.get(((Object)(key)))));
        }
    }
}

