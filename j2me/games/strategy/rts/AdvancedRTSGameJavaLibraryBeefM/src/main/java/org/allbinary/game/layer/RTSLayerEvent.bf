// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2002 AllBinary 
//  
// By agreeing to this license you and any business entity you represent are 
// legally bound to the AllBinary Open License Version 1 legal agreement. 
//  
// You may obtain the AllBinary Open License Version 1 legal agreement from 
// AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
//  
// Created By: Travis Berthelot  
namespace AllBinary
{

    public class RTSLayerEvent : AllBinaryEventObject
    {
        public PathFindingLayerInterface rtsLayer;

        public void jfields_RTSLayerEvent()
        {
            this.rtsLayer = NullPathFindingLayer.NULL_PATH_FINDING_LAYER;
        }
    

        public this(PathFindingLayerInterface rtsLayer) : base(rtsLayer)
        {
            this.jfields_RTSLayerEvent();
        
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("RTSLayerEvent: \n");
        stringBuffer.append_("RTSLayer: ");
        stringBuffer.append_(JR.toString(this.getRtsLayer()));
        return JR.toString(stringBuffer);
        }
    

        public virtual PathFindingLayerInterface getRtsLayer()
        {
        return this.rtsLayer;
        }
    

        public virtual void setRtsLayer(PathFindingLayerInterface rtsLayer)
        {
        this.rtsLayer = rtsLayer;
        }
    }
}

