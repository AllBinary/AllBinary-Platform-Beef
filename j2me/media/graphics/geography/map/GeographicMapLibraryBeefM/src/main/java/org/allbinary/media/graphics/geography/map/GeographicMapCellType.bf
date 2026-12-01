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

    public class GeographicMapCellType
    {
        public LogUtil logUtil;
        public int32 type;
        public static GeographicMapCellType[] NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY;
        public static GeographicMapCellType NULL_GEOGRAPHIC_MAP_CELL_TYPE;

        static this()
        {
            GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY = new GeographicMapCellType[0];
            GeographicMapCellType.NULL_GEOGRAPHIC_MAP_CELL_TYPE = new GeographicMapCellType(JInteger.MIN_VALUE, 0);
        }

        public void jfields_GeographicMapCellType()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(int32 type, int32 reset)
        {
            this.jfields_GeographicMapCellType();
        this.type = type;
        if (type != JInteger.MIN_VALUE)
        {
            GeographicMapCellTypeFactory geographicMapCellTypeFactory = GeographicMapCellTypeFactory.getInstance();
            GeographicMapCellType[] geographicMapCellTypeArray = geographicMapCellTypeFactory.getGeographicMapCellTypeArray();
            if ((geographicMapCellTypeArray[type] == null) || (reset == 1))
            {
                geographicMapCellTypeArray[type] = this;
            }
            else
            {
                if (reset != (-1))
                {
                    { JR.Throw(new JRuntimeException()); return; }
                }
            }
        }
        }
    

        public virtual int32 getType()
        {
        return this.type;
        }
    

        public override String toString()
        {
        return JR.toString(SmallIntegerSingletonFactory.getInstance().getAt(this.type));
        }
    }
}

