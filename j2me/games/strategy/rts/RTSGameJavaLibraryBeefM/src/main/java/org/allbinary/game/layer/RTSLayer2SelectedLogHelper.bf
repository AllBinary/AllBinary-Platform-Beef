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

    public class RTSLayer2SelectedLogHelper : RTSLayer2LogHelper
    {
        public LogUtil logUtil;
        public String TRACK_TO_FIRE_OR_MOVE;
        public String BUILDING_CHASE;
        public static RTSLayer2SelectedLogHelper instanceC;

        static this()
        {
            RTSLayer2SelectedLogHelper.instanceC = new RTSLayer2SelectedLogHelper();
        }

        public this()
        {
            this.jfields_RTSLayer2SelectedLogHelper();
        }

        public void jfields_RTSLayer2SelectedLogHelper()
        {
            this.logUtil = LogUtil.getInstance();
            this.TRACK_TO_FIRE_OR_MOVE = "trackTo:fireOrMove";
            this.BUILDING_CHASE = "buildingChase";
        }
    

        public static RTSLayer2SelectedLogHelper getInstance()
        {
        return RTSLayer2SelectedLogHelper.instanceC;
        }
    

        public override void steeringUp(PathFindingLayerInterface pathFindingLayerInterface)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(pathFindingLayerInterface.getName()).append_(" steering - Up")), this, this.TRACK_TO_FIRE_OR_MOVE);
        }
    

        public override void steeringFireOrStop(PathFindingLayerInterface pathFindingLayerInterface)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(pathFindingLayerInterface.getName()).append_(" steering - Fire/All Stop")), this, this.TRACK_TO_FIRE_OR_MOVE);
        }
    

        public override void buildingAbove(PathFindingLayerInterface pathFindingLayerInterface)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(pathFindingLayerInterface.getName()).append_(" Building Above")), this, this.BUILDING_CHASE);
        }
    

        public override void buildingChaseLeft(PathFindingLayerInterface pathFindingLayerInterface, int32 angle)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(pathFindingLayerInterface.getName()).append_(" steering - Going Left: ").appendint(angle)), this, this.BUILDING_CHASE);
        }
    

        public override void buildingChaseRight(PathFindingLayerInterface pathFindingLayerInterface, int32 angle)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(pathFindingLayerInterface.getName()).append_(" steering - Going Right: ").appendint(angle)), this, this.BUILDING_CHASE);
        }
    

        public override void buildingDown(PathFindingLayerInterface pathFindingLayerInterface)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(pathFindingLayerInterface.getName()).append_(" Building Below")), this, this.BUILDING_CHASE);
        }
    

        public override void buildingChaseDown(PathFindingLayerInterface pathFindingLayerInterface, int32 angle)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(pathFindingLayerInterface.getName()).append_(" steering - Going Down: ").appendint(angle)), this, this.BUILDING_CHASE);
        }
    

        public override void buildingChaseUp(PathFindingLayerInterface pathFindingLayerInterface, int32 angle)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(pathFindingLayerInterface.getName()).append_(" steering - Going Up: ").appendint(angle)), this, this.BUILDING_CHASE);
        }
    

        public virtual void buildingLeft(PathFindingLayerInterface pathFindingLayerInterface)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(pathFindingLayerInterface.getName()).append_(" Building Left")), this, this.BUILDING_CHASE);
        }
    

        public virtual void buildingRight(PathFindingLayerInterface pathFindingLayerInterface)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(pathFindingLayerInterface.getName()).append_(" Building Right")), this, this.BUILDING_CHASE);
        }
    }
}

