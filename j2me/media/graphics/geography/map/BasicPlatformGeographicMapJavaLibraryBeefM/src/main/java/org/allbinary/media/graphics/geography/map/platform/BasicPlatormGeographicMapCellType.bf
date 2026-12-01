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

    public class BasicPlatormGeographicMapCellType
    {
        public int32[] types;
    

        public static BasicPlatormGeographicMapCellType createType(int32 type)
        {
        BasicArrayList types = new BasicArrayListS(1);
        types.add(SmallIntegerSingletonFactory.getInstance().getAt(type));
        BasicPlatormGeographicMapCellType basicPlatormGeographicMapCellType = new BasicPlatormGeographicMapCellType(types);
        return basicPlatormGeographicMapCellType;
        }
    

        public this(BasicArrayList types)
        {
        int32 size = types.size();
        int32[] typeArray = new int32[size];
        Object typeAsInteger = null;
        int32 type = 0;
        for (int32 index = 0; index < size; index++)
        {
            typeAsInteger = (((Object)(types.get(index))));
            type = JR.intValue(typeAsInteger);
            JR.ignore(new GeographicMapCellType(type, 0));
            typeArray[index] = type;
        }
        this.types = typeArray;
        }
    

        public virtual bool isType(GeographicMapCellType type)
        {
        return this.hasType(type.getType());
        }
    

        public virtual bool hasType(int32 type)
        {
        int32 size = ((int32)this.types.Count);
        for (int32 index = 0; index < size; index++)
        {
            if (this.types[index] == type)
            {
                return true;
            }
        }
        return false;
        }
    }
}

