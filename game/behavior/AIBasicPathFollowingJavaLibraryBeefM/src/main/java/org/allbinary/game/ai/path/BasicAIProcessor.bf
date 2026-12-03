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

    public class BasicAIProcessor
    {
        public String name;
        public GeographicMapCellHistory geographicMapCellHistory;
        public BasicArrayList geographicMapCellPositionBasicArrayList;
        public GeographicMapCellPathHistoryInfo geographicMapCellPathHistoryInfo;
        public BasicDirectionAIHelper basicAI;
        public GeographicMapDirectionUtil geographicMapDirectionUtil;

        public void jfields_BasicAIProcessor()
        {
            this.geographicMapDirectionUtil = GeographicMapDirectionUtil.getInstance();
        }
    

        public this(String name, GeographicMapCellHistory geographicMapCellHistory, GeographicMapCellPathHistoryInfo geographicMapCellPathHistoryInfo, BasicArrayList chosenPathList, AngleInfo angleInfo, int32 seed)
        {
            this.jfields_BasicAIProcessor();
        this.name = name;
        this.geographicMapCellHistory = geographicMapCellHistory;
        this.geographicMapCellPositionBasicArrayList = chosenPathList;
        this.geographicMapCellPathHistoryInfo = geographicMapCellPathHistoryInfo;
        this.setName(name);
        this.setNewPath(geographicMapCellHistory, chosenPathList);
        this.basicAI = new BasicDirectionAIHelper(this.getName(), angleInfo);
        }
    

        public void setNewPath(GeographicMapCellHistory geographicMapCellHistory, BasicArrayList chosenPathList)
        {
        this.setGeographicMapCellHistory(geographicMapCellHistory);
        this.geographicMapCellPositionBasicArrayList = chosenPathList;
        this.init();
        }
    

        public virtual void init()
        {
        this.geographicMapCellPathHistoryInfo = new GeographicMapCellPathHistoryInfo();
        this.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition(((GeographicMapCellPosition)(Object)(this.geographicMapCellPositionBasicArrayList.get(this.geographicMapCellPositionBasicArrayList.size() - 1))));
        this.geographicMapCellPathHistoryInfo.setNextOnPathGeographicMapCellPosition(((GeographicMapCellPosition)(Object)(this.geographicMapCellPositionBasicArrayList.get(this.geographicMapCellPositionBasicArrayList.size() - 1))));
        this.update();
        }
    

        public int32 goTowardNextChosenOnPathPosition(GeographicMapCellPosition currentGeographicMapCellPosition)
        {
        int32 keyDirection = -1;
        GeographicMapCellPosition goToGeographicMapCellPosition = this.geographicMapCellPathHistoryInfo.getNextChosenOnPathGeographicMapCellPosition();
        Direction geographicMapDirectionData = this.geographicMapDirectionUtil.getDirectionFromCellPositionToAdjacentCellPosition(currentGeographicMapCellPosition, goToGeographicMapCellPosition);
        if (JR.same(geographicMapDirectionData, DirectionFactory.getInstance().NOT_BORDERED_WITH))
        {
            geographicMapDirectionData = this.geographicMapDirectionUtil.getDirectionFromCellPositionToCellPosition(currentGeographicMapCellPosition, goToGeographicMapCellPosition);
        }
        keyDirection = this.basicAI.getAIKeyPressedFromDirection(geographicMapDirectionData);
        return keyDirection;
        }
    

        public void update()
        {
        this.geographicMapCellPathHistoryInfo.setNextUnvisitedOnPathGeographicMapCellPosition(this.getGeographicMapCellHistory().getFirstUnvisited());
        this.geographicMapCellPathHistoryInfo.setNextChosenOnPathGeographicMapCellPosition(this.geographicMapCellPathHistoryInfo.getNextUnvisitedOnPathGeographicMapCellPosition());
        }
    

        public virtual int32 processAI(AllBinaryLayerManager myManager, GeographicMapCellPosition currentGeographicMapCellPosition)
        {
        int32 keyDirection = -1;
        if (this.geographicMapCellPositionBasicArrayList.contains(currentGeographicMapCellPosition))
        {
            this.update();
            keyDirection = this.goTowardNextChosenOnPathPosition(currentGeographicMapCellPosition);
            this.geographicMapCellPathHistoryInfo.setPreviousOnPathGeographicMapCellPosition(currentGeographicMapCellPosition);
        }
        else
        {
            keyDirection = this.goTowardNextChosenOnPathPosition(currentGeographicMapCellPosition);
        }
        return keyDirection;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public virtual GeographicMapCellPathHistoryInfo getGeographicMapCellPathHistoryInfo()
        {
        return this.geographicMapCellPathHistoryInfo;
        }
    

        public virtual void setGeographicMapCellPathHistoryInfo(GeographicMapCellPathHistoryInfo geographicMapCellPathHistoryInfo)
        {
        this.geographicMapCellPathHistoryInfo = geographicMapCellPathHistoryInfo;
        }
    

        public virtual GeographicMapCellHistory getGeographicMapCellHistory()
        {
        return this.geographicMapCellHistory;
        }
    

        public virtual void setGeographicMapCellHistory(GeographicMapCellHistory geographicMapCellHistory)
        {
        this.geographicMapCellHistory = geographicMapCellHistory;
        }
    }
}

