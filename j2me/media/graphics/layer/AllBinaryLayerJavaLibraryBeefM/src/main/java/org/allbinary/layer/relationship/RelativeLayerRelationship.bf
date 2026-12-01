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

    public class RelativeLayerRelationship : RelativeRelationship
    {
        public AllBinaryLayer layer;

        public void jfields_RelativeLayerRelationship()
        {
            this.layer = AllBinaryLayer.NULL_ALLBINARY_LAYER;
        }
    

        public this(AllBinaryLayer layer, GPoint point, BasicArrayList typesAllowedList) : base(point, typesAllowedList)
        {
            this.jfields_RelativeLayerRelationship();
        
        this.layer = layer;
        }
    

        public override int32 getX()
        {
        return this.layer.getXP() + base.getX();
        }
    

        public override int32 getY()
        {
        return this.layer.getYP() + base.getY();
        }
    

        public override int32 getZ()
        {
        return this.layer.getZP() + base.getZ();
        }
    }
}

