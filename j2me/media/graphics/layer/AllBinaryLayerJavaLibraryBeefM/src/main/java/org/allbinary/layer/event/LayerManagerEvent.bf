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

    public class LayerManagerEvent : AllBinaryEventObject
    {
        public AllBinaryLayer layerInterface;
        public String crud;

        public void jfields_LayerManagerEvent()
        {
            this.layerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER;
        }
    

        public this(LayerManager layerManager, String crud) : base(layerManager)
        {
            this.jfields_LayerManagerEvent();
        
        this.crud = crud;
        }
    

        public virtual AllBinaryLayer getLayerInterface()
        {
        return this.layerInterface;
        }
    

        public virtual void setLayerInterface(AllBinaryLayer layerInterface)
        {
        this.layerInterface = layerInterface;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("LayerManagerEvent: \n");
        stringBuffer.append_("LayerInterface: ");
        stringBuffer.append_(JR.toString(this.getLayerInterface()));
        stringBuffer.append_("\nCRUD: ");
        stringBuffer.append_(this.crud);
        return JR.toString(stringBuffer);
        }
    }
}

