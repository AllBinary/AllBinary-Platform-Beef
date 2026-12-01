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

    public class LayerPlacementTypeFactory
    {
        public LayerPlacementType MAP;
        public LayerPlacementType LEFT;
        public LayerPlacementType DOWN;
        public LayerPlacementType UP;
        public LayerPlacementType RIGHT;
        public static LayerPlacementTypeFactory instance;

        static this()
        {
            LayerPlacementTypeFactory.instance = new LayerPlacementTypeFactory();
        }

        public this()
        {
            this.jfields_LayerPlacementTypeFactory();
        }

        public void jfields_LayerPlacementTypeFactory()
        {
            this.MAP = new LayerPlacementType(JInteger.MAX_VALUE);
            this.LEFT = new LayerPlacementType(DirectionFactory.getInstance().LEFT.getValue());
            this.DOWN = new LayerPlacementType(DirectionFactory.getInstance().DOWN.getValue());
            this.UP = new LayerPlacementType(DirectionFactory.getInstance().UP.getValue());
            this.RIGHT = new LayerPlacementType(DirectionFactory.getInstance().RIGHT.getValue());
        }
    

        public static LayerPlacementTypeFactory getInstance()
        {
        return LayerPlacementTypeFactory.instance;
        }
    }
}

