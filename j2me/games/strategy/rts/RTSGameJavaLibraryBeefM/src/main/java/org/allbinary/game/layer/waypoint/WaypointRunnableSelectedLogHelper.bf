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

    public class WaypointRunnableSelectedLogHelper : WaypointRunnableLogHelper
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public static WaypointRunnableSelectedLogHelper instanceC;

        static this()
        {
            WaypointRunnableSelectedLogHelper.instanceC = new WaypointRunnableSelectedLogHelper();
        }

        public this()
        {
            this.jfields_WaypointRunnableSelectedLogHelper();
        }

        public void jfields_WaypointRunnableSelectedLogHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public static WaypointRunnableSelectedLogHelper getInstance()
        {
        return WaypointRunnableSelectedLogHelper.instanceC;
        }
    

        public override void start(PathFindingLayerInterface pathFindingLayerInterface)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(pathFindingLayerInterface.getName()).append_(this.commonStrings.START_RUNNABLE)), this, this.commonStrings.RUN);
        }
    

        public override void end(PathFindingLayerInterface pathFindingLayerInterface)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(pathFindingLayerInterface.getName()).append_(this.commonStrings.END_RUNNABLE)), this, this.commonStrings.RUN);
        }
    }
}

