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

    public class LayerProcessor : LayerProcessorInterface
    {
        public CommonStrings commonStrings;
        public LayerManager layerManager;

        public void jfields_LayerProcessor()
        {
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(LayerManager layerManager)
        {
            this.jfields_LayerProcessor();
        this.layerManager = layerManager;
        }
    

        public virtual void processAt(AllBinaryLayerManager allBinaryLayerManager, AllBinaryLayer layerInterface, int32 index)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual bool isProcessorLayer(AllBinaryLayer layerInterface)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual LayerManager getLayerManager()
        {
        return this.layerManager;
        }
    

        public virtual void process(AllBinaryLayerManager allBinaryLayerManager)
        {
        LayerManager layerManager = this.getLayerManager();
        int32 size = layerManager.getSize();
        for (int32 index = 0; index < size; index++)
        {
            this.processAt(allBinaryLayerManager, ((AllBinaryLayer)(Object)(layerManager.getLayerAt(index))), index);
        }
        }
    }
}

