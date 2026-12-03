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

    public class HealLayerCircularStaticPool : AllBinaryLayerCircularPool
    {
    

        public this(AllBinaryLayerFactoryInterface allbinaryLayerFactoryInterface, int32 total)
        {
        base.initAllBinaryLayerCircularPool(allbinaryLayerFactoryInterface, total);
        }
    

        public virtual void visit(AllBinaryLayer sourceLayerInterface)
        {
        HealLayer healLayer = ((HealLayer)(Object)(this.getNextInstance()));
        HealthInterfaceCompositeInterface healthInterfaceCompositeInterface = ((HealthInterfaceCompositeInterface)(Object)(sourceLayerInterface));
        HealthInterface healthInterface = healthInterfaceCompositeInterface.getHealthInterface();
        healLayer.visit(healthInterface);
        }
    }
}

