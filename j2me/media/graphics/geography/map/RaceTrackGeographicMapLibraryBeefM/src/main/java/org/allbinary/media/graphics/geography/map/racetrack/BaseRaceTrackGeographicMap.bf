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

    public class BaseRaceTrackGeographicMap : BasicGeographicMap, RaceTrackGeographicMapInterface
    {
        public LogUtil logUtil;
        public RaceTrackInfo raceTrackInfo;
        public RaceTrackData raceTrackData;
        public BasicGeographicMap miniGeographicMap;

        public void jfields_BaseRaceTrackGeographicMap()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData, AllBinaryTiledLayer tiledLayer, BasicGeographicMap miniGeographicMap, GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory geographicMapCellTypeFactory) : base(raceTrackInfo.getId(), raceTrackInfo.getName(), raceTrackData.getCellTypeIdToGeographicMapCellTypeArray(), tiledLayer, raceTrackInfo.getForegroundBasicColor(), raceTrackInfo.getBackgroundBasicColor(), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        {
            this.jfields_BaseRaceTrackGeographicMap();
        
        this.raceTrackInfo = raceTrackInfo;
        this.raceTrackData = raceTrackData;
        this.miniGeographicMap = miniGeographicMap;
        AllBinaryTiledLayer miniTiledLayer = this.miniGeographicMap.getAllBinaryTiledLayer();
        if (miniTiledLayer.getColumns() != this.getGeographicMapCellPositionFactory().getColumns())
        {
            String error = JR.toString(new StringMaker().append_("RaceTrackMap has incorrect Mini Map columns: ").appendint(miniTiledLayer.getColumns()).append_(" != ").appendint(this.getGeographicMapCellPositionFactory().getColumns()));
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            { JR.Throw(new JException(error)); return; }
        }
        if (miniTiledLayer.getRows() != this.getGeographicMapCellPositionFactory().getRows())
        {
            String error = "RaceTrackMap has incorrect Mini Map rows";
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR);
            { JR.Throw(new JException(error)); return; }
        }
        }
    

        public virtual RaceTrackInfo getRaceTrackInfo()
        {
        return this.raceTrackInfo;
        }
    

        public virtual void setRaceTrackInfo(RaceTrackInfo aRaceTrackInfo)
        {
        this.raceTrackInfo = aRaceTrackInfo;
        }
    

        public virtual void setMiniBasicGeographicMap(BasicGeographicMap miniBasicGeographicMap)
        {
        this.miniGeographicMap = miniBasicGeographicMap;
        }
    

        public virtual BasicGeographicMap getMiniBasicGeographicMap()
        {
        return this.miniGeographicMap;
        }
    

        public virtual RaceTrackData getRaceTrackData()
        {
        return this.raceTrackData;
        }
    

        public virtual void setRaceTrackData(RaceTrackData raceTrackData)
        {
        this.raceTrackData = raceTrackData;
        }
    

        public override Object getId()
        {
        return base.getId();
        }
    

        public override String getName()
        {
        return base.getName();
        }
    

        public override void reset()
        {
        base.reset();
        }
    

        public override AllBinaryTiledLayer getAllBinaryTiledLayer()
        {
        return base.getAllBinaryTiledLayer();
        }
    

        public override int32 getCellTypeFromMapCellTypeInt(int32 cellTypeId)
        {
        return base.getCellTypeFromMapCellTypeInt(cellTypeId);
        }
    

        public override GeographicMapCellType getCellTypeAt(GeographicMapCellPosition cellPosition)
        {
        return base.getCellTypeAt(cellPosition);
        }
    

        public override BasicColor getForegroundBasicColor()
        {
        return base.getForegroundBasicColor();
        }
    

        public override BasicColor getBackgroundBasicColor()
        {
        return base.getBackgroundBasicColor();
        }
    }
}

