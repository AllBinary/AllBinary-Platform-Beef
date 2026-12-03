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

    public class DropLayerProcessor : BasicLayerProcessor
    {
        public static BasicLayerProcessor LAYER_PROCESSOR;

        static this()
        {
            DropLayerProcessor.LAYER_PROCESSOR = new DropLayerProcessor();
        }
    

        public this()
        {
        }
    

        public static BasicLayerProcessor getInstance()
        {
        return DropLayerProcessor.LAYER_PROCESSOR;
        }
    

        public override void process(AllBinaryLayerManager allBinaryLayerManager)
        {
        BasicArrayList list = this.getList();
        int32 size = list.size();
        AllBinaryLayer layerInterface = null;
        DropLayerInterface dropLayerInterface = null;
        for (int32 index = 0; index < size; index++)
        {
            layerInterface = ((AllBinaryLayer)(Object)(list.objectArray[index]));
            dropLayerInterface = ((DropLayerInterface)(Object)(layerInterface));
            layerInterface = ((AllBinaryLayer)(Object)(dropLayerInterface.getDroppedLayer()));
            allBinaryLayerManager.append_(layerInterface);
        }
        list.clear();
        }
    }
}

