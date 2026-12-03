// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2006 AllBinary 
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

    public class CollidableUnitBehavior : CollidableRTSBehavior
    {
        public LayerPartialCellPositionsUtil layerPartialCellPositionsUtil;
        public SimpleSteeringVisitor simpleSteeringVisitor;

        public void jfields_CollidableUnitBehavior()
        {
            this.layerPartialCellPositionsUtil = LayerPartialCellPositionsUtil.getInstance();
            this.simpleSteeringVisitor = new SimpleSteeringVisitor();
        }
    

        public this(bool collidable) : base(collidable)
        {
            this.jfields_CollidableUnitBehavior();
        
        }
    

        public override void collideNone(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
        {
        this.chase(ownerLayer, collidableInterfaceCompositeInterface);
        AdvancedRTSGameLayer rtsLayer = ((AdvancedRTSGameLayer)(Object)(collidableInterfaceCompositeInterface));
        if (rtsLayer.getType() == UnitLayer.getStaticType())
        {
            this.collideUnit(ownerLayer, ((UnitLayer)(Object)(rtsLayer)));
        }
        }
    

        public bool steer(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
        {
        UnitLayer ownerUnitLayer = ((UnitLayer)(Object)(ownerLayer));
        UnitLayer unitLayer = ((UnitLayer)(Object)(collidableInterfaceCompositeInterface));
        AngleInfo angleInfo2 = unitLayer.getRotationAnimationInterface().getAngleInfoP();
        AngleInfo angleInfo = ownerUnitLayer.getRotationAnimationInterface().getAngleInfoP();
        int32 angle = angleInfo.getAngle() - angleInfo2.getAngle();
        if ((angle < 90) || (angle > 270))
        {
            return true;
        }
        else if ((angle >= 90) || (angle <= 270))
        {
            ownerUnitLayer.getGameKeyEventList().add(GameKeyEventFactory.getInstance().getInstanceForKey(ownerUnitLayer, Canvas.RIGHT));
            return false;
        }
        { JR.Throw(new JException("Error")); return default; }
        }
    

        public void chase(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collidableInterfaceCompositeInterface)
        {
        AdvancedRTSGameLayer rtsLayer = ((AdvancedRTSGameLayer)(Object)(collidableInterfaceCompositeInterface));
        if (rtsLayer.getType() == UnitLayer.getStaticType())
        {
            if (!(this.simpleSteeringVisitor.getList().contains(collidableInterfaceCompositeInterface)))
            {
                this.simpleSteeringVisitor.getList().add(collidableInterfaceCompositeInterface);
            }
            UnitLayer ownerUnitLayer = ((UnitLayer)(Object)(ownerLayer));
            BasicArrayList list = ownerUnitLayer.getUnitWaypointBehavior().getSteeringVisitorList();
            if (!(list.contains(this.simpleSteeringVisitor)))
            {
                list.add(this.simpleSteeringVisitor);
            }
        }
        }
    

        public virtual void collideUnit(CollidableCompositeLayer ownerLayer, UnitLayer unitLayer)
        {
        UnitLayer ownerUnitLayer = ((UnitLayer)(Object)(ownerLayer));
        BasicArrayList partialPositionList = UnitLayer.getPartialpositionlist();
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(ownerUnitLayer.allBinaryGameLayerManagerP));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        BasicGeographicMap basicGeographicMap = geographicMapInterface;
        DropCellPositionHistory dropCellPositionHistory = DropCellPositionHistory.getInstance();
        TiledLayerUtil tiledLayerUtil = TiledLayerUtil.getInstance();
        AllBinaryTiledLayer tiledLayer = basicGeographicMap.getAllBinaryTiledLayer();
        if ((ownerLayer.getXP() < unitLayer.getXP()) && (ownerLayer.getX2() > unitLayer.getXP()))
        {
            int32 diff = ownerLayer.getWidth() + 1;
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, ownerLayer, -((diff)), 0, partialPositionList);
            if (!(dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)))
            {
                int32 x = unitLayer.getXP() - diff;
                int32 y = ownerLayer.getYP();
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight());
                ownerLayer.setPosition(x, y, ownerLayer.getZP());
            }
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, unitLayer, diff, 0, partialPositionList);
            if (!(dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)))
            {
                int32 x = unitLayer.getXP() + diff;
                int32 y = unitLayer.getYP();
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight());
                unitLayer.setPosition(x, y, unitLayer.getZP());
            }
        }
        if ((ownerLayer.getYP() < unitLayer.getYP()) && (ownerLayer.getY2() > unitLayer.getYP()))
        {
            int32 diff = ownerLayer.getHeight() + 1;
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, ownerLayer, 0, -((diff)), partialPositionList);
            if (!(dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)))
            {
                int32 x = ownerLayer.getXP();
                int32 y = unitLayer.getYP() - diff;
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, ownerLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, ownerLayer.getHeight());
                ownerLayer.setPosition(x, y, ownerLayer.getZP());
            }
            this.layerPartialCellPositionsUtil.getAllDXY(basicGeographicMap, unitLayer, 0, diff, partialPositionList);
            if (!(dropCellPositionHistory.anyCellPositionWithDrop(partialPositionList)))
            {
                int32 x = unitLayer.getXP();
                int32 y = unitLayer.getYP() + diff;
                x = tiledLayerUtil.keepOnMapX(tiledLayer, x, unitLayer.getWidth());
                y = tiledLayerUtil.keepOnMapY(tiledLayer, y, unitLayer.getHeight());
                unitLayer.setPosition(x, y, unitLayer.getZP());
            }
        }
        }
    }

    public class SimpleSteeringVisitor : SteeringVisitor
    {

        public this()
        {
        }
        

        public virtual Object visit(Object anyType)
        {
            LogUtil logUtil = LogUtil.getInstance();
            {
                CollidableCompositeLayer ownerLayer = ((CollidableCompositeLayer)(Object)(anyType));
                if (this.getList().size() > 0)
                {
                    CollidableCompositeLayer allbinaryLayer = ((CollidableCompositeLayer)(Object)(this.getList().get(0)));
                    bool clear = this.steer(ownerLayer, allbinaryLayer);
                    if (clear)
                    {
                        this.getList().clear();
                        return NullUtil.getInstance().NULL_OBJECT;
                    }
                    return BooleanFactory.getInstance().TRUE;
                }
                return NullUtil.getInstance().NULL_OBJECT;
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, this, "visit", e);
                return NullUtil.getInstance().NULL_OBJECT;
            }
        }
    }
}

