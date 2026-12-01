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

    public class AllBinaryLayerManager : LayerManager
    {
        public LayerManagerEventHandler layerManagerEventHandler;
        public LayerManagerEvent createLayerManagerEvent;
        public LayerManagerEvent deleteLayerManagerEvent;
        public LayerProcessor[] basicLayerProcessorArray;

        public void jfields_AllBinaryLayerManager()
        {
            this.layerManagerEventHandler = LayerManagerEventHandler.getInstance();
            this.createLayerManagerEvent = new LayerManagerEvent(this, this.layerManagerEventHandler.CREATE);
            this.deleteLayerManagerEvent = new LayerManagerEvent(this, this.layerManagerEventHandler.DELETE);
            this.basicLayerProcessorArray = new LayerProcessor[0];
        }
    

        public this() : base(LayerManagerNoDebug.getInstance())
        {
            this.jfields_AllBinaryLayerManager();
        
        }
    

        public virtual LayerProcessor[] getLayerProcessorArray()
        {
        return this.basicLayerProcessorArray;
        }
    

        public virtual void setLayerProcessorArray(LayerProcessor[] layerProcessorArray)
        {
        this.basicLayerProcessorArray = layerProcessorArray;
        }
    

        public void log()
        {
        int32 size = ((int32)this.basicLayerProcessorArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            LayerProcessor layerProcessorInterface = this.basicLayerProcessorArray[index];
        }
        }
    

        public override void append_(AllBinaryLayer layerInterface)
        {
        if (!(this.contains(layerInterface)))
        {
            this.appendProcessors(layerInterface);
            base.append_(layerInterface);
        }
        }
    

        public override void appendAt(AllBinaryLayer layerInterface, int32 index)
        {
        if (!(this.contains(layerInterface)))
        {
            this.appendProcessors(layerInterface);
            base.appendAt(layerInterface, index);
        }
        }
    

        public void appendProcessors(AllBinaryLayer layerInterface)
        {
        this.createLayerManagerEvent.setLayerInterface(layerInterface);
        this.layerManagerEventHandler.fireEvent(this.createLayerManagerEvent);
        LayerProcessor layerProcessorInterface = null;
        for (int32 index = ((int32)this.basicLayerProcessorArray.Count); (--index) >= 0; )
        {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            if (layerProcessorInterface.isProcessorLayer(layerInterface))
            {
                layerProcessorInterface.getLayerManager().append_(layerInterface);
            }
        }
        }
    

        public override void remove(AllBinaryLayer layerInterface)
        {
        this.deleteLayerManagerEvent.setLayerInterface(layerInterface);
        this.layerManagerEventHandler.fireDeleteEvent(this.deleteLayerManagerEvent);
        LayerProcessor layerProcessorInterface = null;
        for (int32 index = ((int32)this.basicLayerProcessorArray.Count); (--index) >= 0; )
        {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            layerProcessorInterface.getLayerManager().remove(layerInterface);
        }
        base.remove(layerInterface);
        }
    

        public virtual void process()
        {
        LayerProcessor layerProcessorInterface = null;
        int32 size = ((int32)this.basicLayerProcessorArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            layerProcessorInterface.process(this);
        }
        }
    

        public override void cleanup()
        {
        LayerProcessor layerProcessorInterface = null;
        int32 size = ((int32)this.basicLayerProcessorArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            layerProcessorInterface = this.basicLayerProcessorArray[index];
            layerProcessorInterface.getLayerManager().cleanup();
        }
        base.cleanup();
        }
    }
}

