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

    public class GeographicMapCellPositionFactory : GeographicMapCellPositionBaseFactory
    {
        public LogUtil logUtil;
        public static ABHashtable hashtable;

        static this()
        {
            GeographicMapCellPositionFactory.hashtable = StdUtil.getInstance().createHashtable();
        }

        public this()
        {
            this.jfields_GeographicMapCellPositionFactory();
        }

        public void jfields_GeographicMapCellPositionFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public override BasicGeographicMapCellPositionFactory getInstance(BasicGeographicMap geographicMapInterface)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        AllBinaryTiledLayer allBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        Object geographicMapCellPositionFactoryCanBeNull = GeographicMapCellPositionFactory.hashtable.get(allBinaryTiledLayer.getDataId());
        if (geographicMapCellPositionFactoryCanBeNull == null)
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_("Creating GeographicMapCellPositionFactory for TileLayer: ").appendint(allBinaryTiledLayer.getDataId().intValue())), this, commonStrings.GET_INSTANCE);
            geographicMapCellPositionFactoryCanBeNull = new BasicGeographicMapCellPositionFactory(geographicMapInterface);
            GeographicMapCellPositionFactory.hashtable.put(allBinaryTiledLayer.getDataId(), geographicMapCellPositionFactoryCanBeNull);
            return ((BasicGeographicMapCellPositionFactory)(Object)(geographicMapCellPositionFactoryCanBeNull));
        }
        else
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_("Reusing GeographicMapCellPositionFactory for TileLayer: ").appendint(allBinaryTiledLayer.getDataId().intValue())), this, commonStrings.GET_INSTANCE);
            return ((BasicGeographicMapCellPositionFactory)(Object)(geographicMapCellPositionFactoryCanBeNull));
        }
        }
    

        public static ABHashtable getHashtable()
        {
        return GeographicMapCellPositionFactory.hashtable;
        }
    }
}

