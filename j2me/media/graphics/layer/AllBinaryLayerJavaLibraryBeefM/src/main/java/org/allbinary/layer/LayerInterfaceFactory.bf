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

    public class LayerInterfaceFactory
    {
        public LogUtil logUtil;
        public BasicArrayList list;
        public String HASHTABLE_LABEL;
        public static LayerInterfaceFactory SINGLETON;

        static this()
        {
            LayerInterfaceFactory.SINGLETON = new LayerInterfaceFactory();
        }

        public this()
        {
            this.jfields_LayerInterfaceFactory();
        }

        public void jfields_LayerInterfaceFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.list = BasicArrayListUtil.getInstance().getImmutableInstance();
            this.HASHTABLE_LABEL = "Hashtable: ";
        }
    

        public static LayerInterfaceFactory getInstance()
        {
        return LayerInterfaceFactory.SINGLETON;
        }
    

        public virtual void init()
        {
        this.list = new BasicArrayListD();
        }
    

        public virtual AllBinaryLayer getNexInstance(ABHashtable hashtable, int32 x, int32 y, int32 z)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(JR.toString(new StringMaker().append_(this.HASHTABLE_LABEL).append_(StringUtil.getInstance().toString(hashtable))), this, commonStrings.GET_INSTANCE);
        Object typeInteger = ((Object)(hashtable.get(((Object)(Layer.ID)))));
        LayerInterfaceFactoryInterface layerInterfaceFactoryInterface = ((LayerInterfaceFactoryInterface)(Object)(this.list.objectArray[JR.intValue(typeInteger) - 1]));
        return layerInterfaceFactoryInterface.getNextInstance(hashtable, x, y, z);
        }
    

        public virtual void add(LayerInterfaceFactoryInterface layerInterfaceFactoryInterface)
        {
        this.list.add(layerInterfaceFactoryInterface);
        }
    }
}

