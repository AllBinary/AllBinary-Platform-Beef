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

    public class OptimizedGameInputLayerProcessorForCollidableLayer : LayerProcessor
    {
    

        public this() : base(new OptimizedGameInputLayerManager())
        {
        
        }
    

        public override void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int32 index)
        {
        AllBinaryGameLayer gameInputInterface = ((AllBinaryGameLayer)(Object)(layerInterface));
        gameInputInterface.processInput(allBinaryLayerManager);
        }
    

        public override bool isProcessorLayer(AllBinaryLayer layerInterface)
        {
        if (layerInterface.implmentsGameInputInterface())
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    }
}

