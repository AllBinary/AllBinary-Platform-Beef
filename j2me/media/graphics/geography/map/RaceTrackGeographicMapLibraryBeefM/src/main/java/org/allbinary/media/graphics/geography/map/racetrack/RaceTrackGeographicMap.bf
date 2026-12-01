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

    public class RaceTrackGeographicMap : BaseRaceTrackGeographicMap
    {
        public CustomMapGeneratorBase customMapGenerator;
    

        public this(RaceTrackInfo raceTrackInfo, RaceTrackData raceTrackData, AllBinaryTiledLayerFactoryInterface tiledLayerFactoryInterface, GeographicMapCellPositionFactoryInterface geographicMapCellPositionFactoryInterface, GeographicMapCellPositionBaseFactory geographicMapCellPositionBaseFactory, GeographicMapCellTypeFactory geographicMapCellTypeFactory, CustomMapGeneratorBaseFactory customMapGeneratorBaseFactory) : base(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface.getInstance(raceTrackInfo, raceTrackData), new BasicGeographicMapFactory().getInstance(raceTrackInfo, raceTrackData, tiledLayerFactoryInterface, geographicMapCellPositionFactoryInterface, geographicMapCellTypeFactory), geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory)
        {
        
        this.customMapGenerator = customMapGeneratorBaseFactory.create(this);
        }
    

        public virtual CustomMapGeneratorBase getCustomMapGenerator()
        {
        return this.customMapGenerator;
        }
    

        public virtual bool isValid(GeographicMapCellPosition geographicMapCellPosition)
        {
        int32[][] customMapArray = this.customMapGenerator.getCustomMapArray();
        if (geographicMapCellPosition.getColumn() >= ((int32)customMapArray[0].Count))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Column: ");
            stringBuffer.appendint(geographicMapCellPosition.getColumn());
            stringBuffer.append_(" not in: ");
            stringBuffer.appendint(((int32)customMapArray[0].Count));
            this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
            if (geographicMapCellPosition.getColumn() == ((int32)customMapArray[0].Count))
            {
                return true;
            }
            else
            {
                return false;
            }
        }
        else if (geographicMapCellPosition.getRow() > ((int32)customMapArray.Count))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Row: ");
            stringBuffer.appendint(geographicMapCellPosition.getRow());
            stringBuffer.append_(" not in: ");
            stringBuffer.appendint(((int32)customMapArray.Count));
            this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
            if (geographicMapCellPosition.getRow() == ((int32)customMapArray.Count))
            {
                return true;
            }
            else
            {
                return false;
            }
        }
        return true;
        }
    }
}

