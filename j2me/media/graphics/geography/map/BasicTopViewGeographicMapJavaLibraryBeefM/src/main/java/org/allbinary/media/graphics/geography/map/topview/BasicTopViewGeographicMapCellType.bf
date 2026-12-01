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

    public class BasicTopViewGeographicMapCellType
    {
        public LogUtil logUtil;
        public String name;
        public int32 cost;
        public int32[] types;

        public void jfields_BasicTopViewGeographicMapCellType()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static BasicTopViewGeographicMapCellType createType(String name, int32 type, int32 cost)
        {
        BasicArrayList types = new BasicArrayListS(1);
        types.add(type);
        return new BasicTopViewGeographicMapCellType(name, types, cost);
        }
    

        public this(String name, BasicArrayList types, int32 cost)
        {
            this.jfields_BasicTopViewGeographicMapCellType();
        int32 size = types.size();
        int32[] typeArray = new int32[size];
        Object typeAsInteger = null;
        int32 type = 0;
        for (int32 index = 0; index < size; index++)
        {
            typeAsInteger = (((Object)(types.get(index))));
            type = JR.intValue(typeAsInteger);
            if (GeographicMapCellTypeFactory.getInstance().getGeographicMapCellTypeArray()[type] == null)
            {
                JR.ignore(new RaceTrackGeographicMapCellType(name, type, cost, 0));
            }
            else
            {
            }
            typeArray[index] = type;
        }
        this.name = name;
        this.cost = cost;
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
    

        public virtual int32[] getTypes()
        {
        return this.types;
        }
    

        public override String toString()
        {
        StringMaker stringMaker = new StringMaker();
        int32 size = ((int32)this.types.Count);
        for (int32 index = 0; index < size; index++)
        {
            stringMaker.appendint(this.types[index]).append_(CommonSeps.getInstance().COMMA);
        }
        return JR.toString(stringMaker);
        }
    }
}

