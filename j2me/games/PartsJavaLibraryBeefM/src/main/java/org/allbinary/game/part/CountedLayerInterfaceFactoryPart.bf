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

    public class CountedLayerInterfaceFactoryPart : PartInterface, UpdateMyFontInterface
    {
        public MyFontProcessor updateMyFontProcessor;
        public MyFontProcessor myFontProcessor;
        public Animation animationInterface;
        public int32 total;
        public char16[] totalString;
        public int32 xOffset;
        public CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory;
        public PrimitiveLongUtil primitiveLongUtil;
        public static CountedLayerInterfaceFactoryPart NULL_COUNTED_LAYER_INTERFACE_FACTORY;

        static this()
        {
            CountedLayerInterfaceFactoryPart.NULL_COUNTED_LAYER_INTERFACE_FACTORY = new CountedLayerInterfaceFactoryPart(0, CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY);
        }

        public void jfields_CountedLayerInterfaceFactoryPart()
        {
            this.updateMyFontProcessor = new UpdateMyFontProcessor(this);
            this.myFontProcessor = this.updateMyFontProcessor;
            this.animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0);
            this.totalString = NullUtil.getInstance().NULL_CHAR_ARRAY;
            this.countedPickedUpLayerInterfaceFactory = CountedPickedUpLayerInterfaceFactory.NULL_COUNTED_PICKUP_LAYER_FACTORY;
        }
    

        public this(int32 total, CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory)
        {
            this.jfields_CountedLayerInterfaceFactoryPart();
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(1000);
        this.init(total, countedPickedUpLayerInterfaceFactory);
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.setXOffset(font.charsWidth(this.totalString, 0, this.primitiveLongUtil.getCurrentTotalDigits()) + (font.getSize() >> 1));
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public void init(int32 total, CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory)
        {
        this.setCountedPickedUpLayerInterfaceFactory(countedPickedUpLayerInterfaceFactory);
        this.total = total;
        }
    

        public virtual AllBinaryLayer getInstance(ABHashtable hashtable, int32 x, int32 y, int32 z)
        {
        if (this.total > 0)
        {
            this.setTotal(this.total - 1);
            return this.getCountedPickedUpLayerInterfaceFactory().getNextInstance(hashtable, x, y, z);
        }
        else
        {
            { JR.Throw(new JException("No more left. Could use a listener to automatically remove")); return default; }
        }
        }
    

        public virtual int32 getTotal()
        {
        return this.total;
        }
    

        public virtual void setTotal(int32 total)
        {
        this.total = total;
        this.totalString = this.primitiveLongUtil.getCharArray(total);
        this.myFontProcessor = this.updateMyFontProcessor;
        }
    

        public virtual void paint(Graphics graphics)
        {
        this.myFontProcessor.process(graphics);
        }
    

        public virtual void paintThreed(Graphics graphics)
        {
        }
    

        public virtual Animation getAnimationInterface()
        {
        return this.animationInterface;
        }
    

        public virtual void setAnimationInterface(Animation animationInterface)
        {
        this.animationInterface = animationInterface;
        }
    

        public virtual int32 getXOffset()
        {
        return this.xOffset;
        }
    

        public void setXOffset(int32 totalStringWidth)
        {
        this.xOffset = totalStringWidth;
        }
    

        public virtual char16[] getTotalString()
        {
        return this.totalString;
        }
    

        public virtual CountedPickedUpLayerInterfaceFactory getCountedPickedUpLayerInterfaceFactory()
        {
        return this.countedPickedUpLayerInterfaceFactory;
        }
    

        public virtual void setCountedPickedUpLayerInterfaceFactory(CountedPickedUpLayerInterfaceFactory countedPickedUpLayerInterfaceFactory)
        {
        this.countedPickedUpLayerInterfaceFactory = countedPickedUpLayerInterfaceFactory;
        }
    }
}

