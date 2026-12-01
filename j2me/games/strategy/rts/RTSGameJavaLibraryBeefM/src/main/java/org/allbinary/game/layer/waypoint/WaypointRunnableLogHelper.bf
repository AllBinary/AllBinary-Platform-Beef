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

    public class WaypointRunnableLogHelper
    {
        public static WaypointRunnableLogHelper instance;

        static this()
        {
            WaypointRunnableLogHelper.instance = new WaypointRunnableLogHelper();
        }

        public this()
        {
        }
    

        public static WaypointRunnableLogHelper getInstance()
        {
        return WaypointRunnableLogHelper.instance;
        }
    

        public virtual void start(PathFindingLayerInterface pathFindingLayerInterface)
        {
        }
    

        public virtual void end(PathFindingLayerInterface pathFindingLayerInterface)
        {
        }
    }
}

