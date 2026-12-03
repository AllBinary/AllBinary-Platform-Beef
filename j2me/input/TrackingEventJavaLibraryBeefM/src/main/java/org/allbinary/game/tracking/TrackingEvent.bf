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

    public class TrackingEvent : AllBinaryEventObject
    {
        public AllBinaryLayer layerInterface;

        public void jfields_TrackingEvent()
        {
            this.layerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER;
        }
    

        public this(Object allBinaryLayerInterface) : base(allBinaryLayerInterface)
        {
            this.jfields_TrackingEvent();
        
        if (!JR.same(allBinaryLayerInterface, TrackingEventHandler.getInstance()))
        {
            this.setLayerInterface(((AllBinaryLayer)(Object)(allBinaryLayerInterface)));
        }
        }
    

        public virtual void init(Object anyType)
        {
        this.setSource(anyType);
        }
    

        public virtual AllBinaryLayer getLayerInterface()
        {
        return this.layerInterface;
        }
    

        public void setLayerInterface(AllBinaryLayer layerInterface)
        {
        this.layerInterface = layerInterface;
        }
    

        public virtual void setLayerInterfaceForCircularStaticPool(AllBinaryLayer layerInterface)
        {
        this.layerInterface = layerInterface;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("TrackingEvent: \n");
        stringBuffer.append_("LayerInterface: ");
        stringBuffer.append_(JR.toString(this.layerInterface));
        return JR.toString(stringBuffer);
        }
    }
}

