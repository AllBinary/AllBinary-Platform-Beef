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

    public class ServiceReferenceMap : Map
    {
        public ServiceReference serviceReference;
    

        public this(ServiceReference serviceReference)
        {
        this.serviceReference = serviceReference;
        }
    

        public virtual int32 size()
        {
        return -1;
        }
    

        public virtual bool isEmpty()
        {
        return false;
        }
    

        public virtual bool containsKey(Object key)
        {
        return false;
        }
    

        public virtual bool containsValue(Object value)
        {
        return false;
        }
    

        public virtual Object get(Object key)
        {
        return this.serviceReference.getProperty(((String)(Object)(key)));
        }
    

        public virtual Object put(Object key, Object value)
        {
        return null;
        }
    

        public virtual Object remove(Object key)
        {
        return null;
        }
    

        public virtual void putAll(Map m)
        {
        }
    

        public virtual void clear()
        {
        }
    

        public virtual Set keySet()
        {
        String[] keyStringArray = this.serviceReference.getPropertyKeys();
        return null;
        }
    

        public virtual Collection values()
        {
        return null;
        }
    

        public virtual Set entrySet()
        {
        return null;
        }
    

        public static String toString(Map map)
        {
        StringMaker stringBuffer = new StringMaker();
        return JR.toString(stringBuffer);
        }
    }
}

