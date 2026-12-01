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

    public class DestroyedEvent : AllBinaryEventObject
    {
        public AllBinaryGameCanvas allBinaryGameCanvas;
        public AllBinaryLayer allBinaryLayerInterface;

        public void jfields_DestroyedEvent()
        {
            this.allBinaryGameCanvas = NullGameCanvas.getInstance();
            this.allBinaryLayerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER;
        }
    

        public this(AllBinaryGameCanvas combatGameCanvas) : base(DestroyedEventHandler.getInstance())
        {
            this.jfields_DestroyedEvent();
        
        this.setAllBinaryGameCanvas(combatGameCanvas);
        }
    

        public virtual AllBinaryGameCanvas getAllBinaryGameCanvas()
        {
        return this.allBinaryGameCanvas;
        }
    

        public virtual AllBinaryLayer getLayerInterface()
        {
        return this.allBinaryLayerInterface;
        }
    

        public void setAllBinaryGameCanvas(AllBinaryGameCanvas allBinaryGameCanvas)
        {
        this.allBinaryGameCanvas = allBinaryGameCanvas;
        }
    

        public virtual void setLayerInterfaceForCircularStaticPool(AllBinaryLayer allBinaryLayerInterface)
        {
        this.allBinaryLayerInterface = allBinaryLayerInterface;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("DestroyedEvent: \n");
        stringBuffer.append_("AllBinaryLayerInterface: ");
        stringBuffer.append_(JR.toString(this.allBinaryLayerInterface));
        stringBuffer.append_("\nAllBinaryGameCanvas: ");
        stringBuffer.append_(StringUtil.getInstance().toString(this.getAllBinaryGameCanvas()));
        return JR.toString(stringBuffer);
        }
    }
}

