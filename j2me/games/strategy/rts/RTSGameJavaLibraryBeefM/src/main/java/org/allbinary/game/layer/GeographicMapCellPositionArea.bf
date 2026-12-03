// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class GeographicMapCellPositionArea : GeographicMapCellPositionAreaBase
    {
        public CellPositionsUtil cellPositionsUtil;
        public LayerCoveringCellPositionsUtil layerCoveringCellPositionsUtil;
        public BasicArrayList reusableOccupyingGeographicMapCellPositionList;
        public BasicArrayList reusableSurroundingGeographicMapCellPositionList;
        public CircularIndexUtil surroundingCircularIndexUtil;
        public AllBinaryLayer layerInterface;
        public BasicArrayList LIST;
        public BasicArrayList occupyingGeographicMapCellPositionList;
        public BasicArrayList surroundingGeographicMapCellPositionList;

        public void jfields_GeographicMapCellPositionArea()
        {
            this.cellPositionsUtil = CellPositionsUtil.getInstance();
            this.layerCoveringCellPositionsUtil = LayerCoveringCellPositionsUtil.getInstance();
            this.reusableOccupyingGeographicMapCellPositionList = new BasicArrayListS(4);
            this.reusableSurroundingGeographicMapCellPositionList = new BasicArrayListS(12);
            this.surroundingCircularIndexUtil = CircularIndexUtil.createInstance(0);
            this.LIST = BasicArrayListUtil.getInstance().getImmutableInstance();
            this.occupyingGeographicMapCellPositionList = this.LIST;
            this.surroundingGeographicMapCellPositionList = this.LIST;
        }
    

        public this(AllBinaryLayer layerInterface)
        {
            this.jfields_GeographicMapCellPositionArea();
        this.layerInterface = layerInterface;
        }
    

        public override void update(BasicGeographicMap geographicMapInterface)
        {
        this.occupyingGeographicMapCellPositionList = this.layerCoveringCellPositionsUtil.getAllXY(geographicMapInterface, this.layerInterface, this.layerInterface.getXP(), this.layerInterface.getYP(), this.reusableOccupyingGeographicMapCellPositionList);
        this.surroundingGeographicMapCellPositionList = this.cellPositionsUtil.getAllSurrounding(geographicMapInterface, this.occupyingGeographicMapCellPositionList, this.reusableSurroundingGeographicMapCellPositionList);
        this.surroundingCircularIndexUtil.setSize(this.surroundingGeographicMapCellPositionList.size());
        }
    

        public override BasicArrayList getOccupyingGeographicMapCellPositionList()
        {
        return this.occupyingGeographicMapCellPositionList;
        }
    

        public override BasicArrayList getSurroundingGeographicMapCellPositionList()
        {
        return this.surroundingGeographicMapCellPositionList;
        }
    

        public override GeographicMapCellPosition getNextSurroundingGeographicMapCellPosition()
        {
        GeographicMapCellPosition geographicMapCellPosition = ((GeographicMapCellPosition)(Object)(this.surroundingGeographicMapCellPositionList.get(this.surroundingCircularIndexUtil.getIndex())));
        this.surroundingCircularIndexUtil.next();
        return geographicMapCellPosition;
        }
    }
}

