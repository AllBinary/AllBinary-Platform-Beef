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

    public class GeographicMapCellTypeFactory
    {
        public LogUtil logUtil;
        public GeographicMapCellType[] geographicMapCellTypeArray;
        public static GeographicMapCellTypeFactory instance;

        static this()
        {
            GeographicMapCellTypeFactory.instance = new GeographicMapCellTypeFactory();
        }

        public this()
        {
            this.jfields_GeographicMapCellTypeFactory();
        }

        public void jfields_GeographicMapCellTypeFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.geographicMapCellTypeArray = new GeographicMapCellType[512];
        }
    

        public static GeographicMapCellTypeFactory getInstance()
        {
        return GeographicMapCellTypeFactory.instance;
        }
    

        public virtual GeographicMapCellType get(int32 type)
        {
        return this.geographicMapCellTypeArray[type];
        }
    

        public virtual GeographicMapCellType[] getGeographicMapCellTypeArray()
        {
        return this.geographicMapCellTypeArray;
        }
    

        public virtual int32 getStartType()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getEndType()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual int32 getEmptyType()
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    

        public virtual bool isPath(GeographicMapCellType cellType)
        {
        { JR.Throw(new JRuntimeException()); return default; }
        }
    }
}

