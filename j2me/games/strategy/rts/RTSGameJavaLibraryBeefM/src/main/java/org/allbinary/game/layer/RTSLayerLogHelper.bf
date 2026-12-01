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

    public class RTSLayerLogHelper
    {
        public static RTSLayerLogHelper instance;

        static this()
        {
            RTSLayerLogHelper.instance = new RTSLayerLogHelper();
        }

        public this()
        {
        }
    

        public static RTSLayerLogHelper getInstance()
        {
        return RTSLayerLogHelper.instance;
        }
    

        public virtual void setClosestGeographicMapCellHistory(PathFindingLayerInterface associatedAdvancedRTSGameLayer, BasicArrayList pathsList)
        {
        }
    

        public virtual void trackTo(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellPosition nextUnvisitedPathGeographicMapCellPosition, int32 dx, int32 dy, String reason)
        {
        }
    

        public virtual void turnTo(PathFindingLayerInterface associatedAdvancedRTSGameLayer, int32 dx, int32 dy, AngleInfo angleInfo, int32 angle, NamedAngle movementAngle, bool evading, int32 targetAngle)
        {
        }
    

        public virtual void doneMoving(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void closeEnough(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void movingLeft(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void movingRight(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void movingUp(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void movingDown(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void currentMoveEnded(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void evade(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void rotateLeft(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void rotateRight(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void handle(PathFindingLayerInterface associatedAdvancedRTSGameLayer, NamedAngle movementAngle)
        {
        }
    

        public virtual void noRotation(PathFindingLayerInterface associatedAdvancedRTSGameLayer)
        {
        }
    

        public virtual void notOnPath(PathFindingLayerInterface associatedAdvancedRTSGameLayer, GeographicMapCellHistory geographicMapCellHistory, GeographicMapCellPosition currentGeographicMapCellPosition, BasicArrayList pathList)
        {
        }
    }
}

