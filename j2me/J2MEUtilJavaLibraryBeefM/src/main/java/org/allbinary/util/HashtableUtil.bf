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

    public class HashtableUtil
    {
        public EnumerationUtil enumerationUtil;
        public static HashtableUtil instance;

        static this()
        {
            HashtableUtil.instance = new HashtableUtil();
        }

        public this()
        {
            this.jfields_HashtableUtil();
        }

        public void jfields_HashtableUtil()
        {
            this.enumerationUtil = EnumerationUtil.getInstance();
        }
    

        public static HashtableUtil getInstance()
        {
        return HashtableUtil.instance;
        }
    

        public virtual void putAll(ABHashtable fromHashtable, ABHashtable hashtable)
        {
        Enumeration enumeration = fromHashtable.keys();
        Object keyCanBeNull = null;
        Object valueCanBeNull = null;
        while (this.enumerationUtil.hasMoreElements(enumeration))
        {
            keyCanBeNull = this.enumerationUtil.nextElement(enumeration);
            valueCanBeNull = hashtable.get(keyCanBeNull);
            if (valueCanBeNull == null)
            {
            }
            else
            {
                hashtable.put(keyCanBeNull, valueCanBeNull);
            }
        }
        }
    

        public virtual Object[] getKeysAsArray(ABHashtable hashtable)
        {
        Object[] objectArray = new Object[hashtable.size()];
        int32 index = 0;
        Enumeration enumeration = hashtable.keys();
        while (this.enumerationUtil.hasMoreElements(enumeration))
        {
            objectArray[index++] = this.enumerationUtil.nextElement(enumeration);
        }
        return objectArray;
        }
    

        public virtual BasicArrayList getKeysAsList(ABHashtable hashtable)
        {
        BasicArrayList list = new BasicArrayListS(hashtable.size());
        Enumeration enumeration = hashtable.keys();
        while (this.enumerationUtil.hasMoreElements(enumeration))
        {
            list.add(this.enumerationUtil.nextElement(enumeration));
        }
        return list;
        }
    }
}

