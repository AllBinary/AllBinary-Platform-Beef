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

    public class SelectAdvancedRTSLayerVisitor : Visitor
    {
        public SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput;
    

        public this(SelectedRTSLayersPlayerGameInput selectedRTSLayersPlayerGameInput)
        {
        this.selectedRTSLayersPlayerGameInput = selectedRTSLayersPlayerGameInput;
        }
    

        public override Object visit(Object anyType)
        {
        CollidableDestroyableDamageableLayer selectedLayer = ((CollidableDestroyableDamageableLayer)(Object)(anyType));
        if ((!JR.same(selectedLayer, CollidableDestroyableDamageableLayer.getNullInstance())) && (selectedLayer.getType() == BuildingLayer.getStaticType()))
        {
            AdvancedRTSGameLayer rtsGameLayer = ((AdvancedRTSGameLayer)(Object)(selectedLayer));
            AssignWaypointsUtil assignWaypointsUtil = AssignWaypointsUtil.getInstance();
            BasicArrayList list = this.selectedRTSLayersPlayerGameInput.getSelectedBasicArrayList();
            RTSLayer currentRTSLayer = null;
            UnitLayer unitLayer = null;
            for (int32 index = list.size() - 1; index >= 0; index--)
            {
                currentRTSLayer = ((RTSLayer)(Object)(list.get(index)));
                if (currentRTSLayer.getType() == UnitLayer.getStaticType())
                {
                    unitLayer = ((UnitLayer)(Object)(currentRTSLayer));
                    unitLayer.setParentLayer(rtsGameLayer);
                    assignWaypointsUtil.set(unitLayer, rtsGameLayer);
                }
            }
        }
        return NullUtil.getInstance().NULL_OBJECT;
        }
    }
}

