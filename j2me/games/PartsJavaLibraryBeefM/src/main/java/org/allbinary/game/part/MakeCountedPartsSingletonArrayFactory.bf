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

    public class MakeCountedPartsSingletonArrayFactory
    {
        public LogUtil logUtil;
        public BasicArrayList list;
        public static MakeCountedPartsSingletonArrayFactory instance;

        static this()
        {
            MakeCountedPartsSingletonArrayFactory.instance = new MakeCountedPartsSingletonArrayFactory();
        }

        public this()
        {
            this.jfields_MakeCountedPartsSingletonArrayFactory();
        }

        public void jfields_MakeCountedPartsSingletonArrayFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.list = BasicArrayListUtil.getInstance().getImmutableInstance();
        }
    

        public static MakeCountedPartsSingletonArrayFactory getInstance()
        {
        return MakeCountedPartsSingletonArrayFactory.instance;
        }
    

        public virtual PartInterface[] getUpdated(PartInterface[] partInterfaceArray)
        {
        this.list = new BasicArrayListD();
        for (int32 index = 0; index < ((int32)partInterfaceArray.Count); index++)
        {
            this.list.add(partInterfaceArray[index]);
        }
        BasicArrayList countedBasicArrayList = CountedPickedUpLayerInterfaceFactoryPool.getInstance().getList();
        CountedPickedUpLayerInterfaceFactory layerInterfaceFactoryInterface = null;
        int32 size = countedBasicArrayList.size();
        for (int32 index = 0; index < size; index++)
        {
            layerInterfaceFactoryInterface = ((CountedPickedUpLayerInterfaceFactory)(Object)(countedBasicArrayList.objectArray[index]));
            this.list.add(new CountedLayerInterfaceFactoryPart(0, layerInterfaceFactoryInterface));
        }
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Total Parts: ");
        stringBuffer.appendint(this.list.size());
        stringBuffer.append_(" Counted: ");
        stringBuffer.appendint(countedBasicArrayList.size());
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(JR.toString(stringBuffer), this, commonStrings.GET_INSTANCE);
        PartInterface[] newPartInterfaceArray = new PartInterface[this.list.size()];
        int32 newSize = ((int32)newPartInterfaceArray.Count);
        for (int32 index = 0; index < newSize; index++)
        {
            newPartInterfaceArray[index] = ((PartInterface)(Object)(this.list.get(index)));
        }
        return newPartInterfaceArray;
        }
    }
}

