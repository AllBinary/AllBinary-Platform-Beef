// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class RTSLayerSelectedLogHelper : RTSLayerLogHelper
    {
        public LogUtil logUtil;
        public CommonSeps commonSeps;
        public PositionStrings positionStrings;
        public String TRACKTO_TURNTO;
        public static RTSLayerSelectedLogHelper instanceC;

        static this()
        {
            RTSLayerSelectedLogHelper.instanceC = new RTSLayerSelectedLogHelper();
        }

        public this()
        {
            this.jfields_RTSLayerSelectedLogHelper();
        }

        public void jfields_RTSLayerSelectedLogHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonSeps = CommonSeps.getInstance();
            this.positionStrings = PositionStrings.getInstance();
            this.TRACKTO_TURNTO = "trackTo:turnTo";
        }
    

        public static RTSLayerSelectedLogHelper getInstance()
        {
        return RTSLayerSelectedLogHelper.instanceC;
        }
    

        public override void setClosestGeographicMapCellHistory(PathFindingLayerInterface associatedAdvancedRTSGameLayer, BasicArrayList pathsList)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(CommonLabels.getInstance().START);
        stringBuffer.appendint(pathsList.size());
        stringBuffer.append_(" -> ");
        stringBuffer.append_(StringUtil.getInstance().toString(pathsList));
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: setClosestGeographicMapCellHistory");
        }
    

        public override void trackTo(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition, int32 dx, int32 dy, String reason)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(StringUtil.getInstance().toString(nextUnvisitedPathGeographicMapCellPosition));
        stringBuffer.append_(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(reason);
        this.logUtil.putF(JR.toString(stringBuffer), this, "selected: trackTo");
        }
    

        public override void turnTo(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int32 dx, int32 dy, AngleInfo angleInfo, int32 angle, NamedAngle movementAngle, bool evading, int32 targetAngle)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(associatedAdvancedRTSGameLayer.getName());
        stringBuffer.append_(" steering - ");
        stringBuffer.append_(this.positionStrings.DX_LABEL);
        stringBuffer.appendint(dx);
        stringBuffer.append_(this.commonSeps.SPACE);
        stringBuffer.append_(this.positionStrings.DY_LABEL);
        stringBuffer.appendint(dy);
        stringBuffer.append_(" angle: ");
        stringBuffer.appendint(angle);
        stringBuffer.append_(" movementAngle: ");
        stringBuffer.append_(movementAngle.name);
        stringBuffer.append_(this.commonSeps.FORWARD_SLASH);
        stringBuffer.appendshort(movementAngle.getValue());
        if (angleInfo != null)
        {
            int16 angleIncrement = angleInfo.getAngleIncrementInfo().getAngleIncrement();
            stringBuffer.append_(" angleIncrement: ");
            stringBuffer.appendshort(angleIncrement);
        }
        stringBuffer.append_(" Evading: ");
        stringBuffer.appendboolean(evading);
        this.logUtil.putF(JR.toString(stringBuffer), this, this.TRACKTO_TURNTO);
        }
    

        public override void doneMoving(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" steering - done moving 0,0")), this, this.TRACKTO_TURNTO);
        }
    

        public override void closeEnough(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" steering - close enough")), this, this.TRACKTO_TURNTO);
        }
    

        public override void movingLeft(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" steering - allow movingLeft")), this, this.TRACKTO_TURNTO);
        }
    

        public override void movingRight(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" steering - allow movingRight")), this, this.TRACKTO_TURNTO);
        }
    

        public override void movingUp(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" steering - allow movingUp")), this, this.TRACKTO_TURNTO);
        }
    

        public override void movingDown(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" steering - allow movingDown")), this, this.TRACKTO_TURNTO);
        }
    

        public override void currentMoveEnded(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" steering - correct angle, but movement not needed for current deltas so reseting movement angle")), this, this.TRACKTO_TURNTO);
        }
    

        public override void evade(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" steering - evade")), this, this.TRACKTO_TURNTO);
        }
    

        public override void rotateLeft(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" steering - rotating left")), this, this.TRACKTO_TURNTO);
        }
    

        public override void rotateRight(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" steering - rotating right")), this, this.TRACKTO_TURNTO);
        }
    

        public override void handle(PathFindingLayerInterface associatedAdvancedRTSGameLayer, NamedAngle movementAngle)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" steering - movementAngle: ").append_(movementAngle.name).append_(this.commonSeps.FORWARD_SLASH).appendshort(movementAngle.getValue())), this, this.TRACKTO_TURNTO);
        }
    

        public override void noRotation(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(" steering - Do not rotate")), this, this.TRACKTO_TURNTO);
        }
    

        public override void notOnPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellHistory geographicMapCellHistory, GeographicMapCellPosition currentGeographicMapCellPosition, BasicArrayList pathList)
        {
        StringUtil stringUtil = StringUtil.getInstance();
        this.logUtil.putF(JR.toString(new StringMaker().append_(associatedAdvancedRTSGameLayer.getName()).append_(CommonSeps.getInstance().SPACE).appendint(geographicMapCellHistory.getTotalVisited()).append_(CommonSeps.getInstance().SPACE).append_(stringUtil.toString(currentGeographicMapCellPosition)).append_(" - trying to move but not on path: ").append_(stringUtil.toString(pathList))), this, "turnTo");
        }
    }
}

