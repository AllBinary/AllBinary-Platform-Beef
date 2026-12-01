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

    public class RTSLayer2LogHelper
    {
        public static RTSLayer2LogHelper instance;

        static this()
        {
            RTSLayer2LogHelper.instance = new RTSLayer2LogHelper();
        }

        public this()
        {
        }
    

        public static RTSLayer2LogHelper getInstance()
        {
        return RTSLayer2LogHelper.instance;
        }
    

        public virtual void steeringUp(PathFindingLayerInterface pathFindingLayerInterface)
        {
        }
    

        public virtual void steeringFireOrStop(PathFindingLayerInterface pathFindingLayerInterface)
        {
        }
    

        public virtual void buildingAbove(PathFindingLayerInterface pathFindingLayerInterface)
        {
        }
    

        public virtual void buildingChaseLeft(PathFindingLayerInterface pathFindingLayerInterface, int32 angle)
        {
        }
    

        public virtual void buildingChaseRight(PathFindingLayerInterface pathFindingLayerInterface, int32 angle)
        {
        }
    

        public virtual void buildingDown(PathFindingLayerInterface pathFindingLayerInterface)
        {
        }
    

        public virtual void buildingChaseDown(PathFindingLayerInterface pathFindingLayerInterface, int32 angle)
        {
        }
    

        public virtual void buildingChaseUp(PathFindingLayerInterface pathFindingLayerInterface, int32 angle)
        {
        }
    

        public virtual void buildingLeft()
        {
        }
    

        public virtual void buildingRight()
        {
        }
    }
}

