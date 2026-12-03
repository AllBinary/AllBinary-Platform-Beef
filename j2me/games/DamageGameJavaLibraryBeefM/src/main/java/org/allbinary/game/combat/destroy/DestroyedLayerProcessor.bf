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

    public class DestroyedLayerProcessor : BasicLayerProcessor
    {
        public static BasicLayerProcessor DESTROYED_LAYER_PROCESSOR;

        static this()
        {
            DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR = BasicLayerProcessor.NULL_LAYER_PROCESSOR;
        }
    

        public this()
        {
        }
    

        public static void init()
        {
        DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR = new DestroyedLayerProcessor();
        }
    

        public static BasicLayerProcessor getInstance()
        {
        return DestroyedLayerProcessor.DESTROYED_LAYER_PROCESSOR;
        }
    

        public override void process(AllBinaryLayerManager allBinaryLayerManager)
        {
        BasicArrayList list = this.getList();
        int32 size = list.size();
        DestroyedEventHandler destroyedEventHandler = DestroyedEventHandler.getInstance();
        DestroyEventCircularStaticPool destroyEventCircularStaticPool = DestroyEventCircularStaticPool.getInstance();
        DestroyedEvent destroyedEvent = null;
        AllBinaryLayer layerInterface = null;
        for (int32 index = 0; index < size; index++)
        {
            Object layerInterfaceCanBeNull = list.objectArray[index];
            if (layerInterfaceCanBeNull != null)
            {
                layerInterface = ((AllBinaryLayer)(Object)(layerInterfaceCanBeNull));
                allBinaryLayerManager.remove(layerInterface);
                destroyedEvent = destroyEventCircularStaticPool.getInstanceForLayer(layerInterface);
                destroyedEventHandler.fireEvent(destroyedEvent);
            }
            else
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
            }
        }
        list.clear();
        }
    }
}

