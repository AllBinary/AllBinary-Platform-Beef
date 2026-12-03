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

    public class ArtificialIntelligenceInterfaceFactoryInterfaceFactory
    {
        public BasicArrayList list;
        public static ArtificialIntelligenceInterfaceFactoryInterfaceFactory SINGLETON;

        static this()
        {
            ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON = new ArtificialIntelligenceInterfaceFactoryInterfaceFactory();
        }

        public this()
        {
            this.jfields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory();
        }

        public void jfields_ArtificialIntelligenceInterfaceFactoryInterfaceFactory()
        {
            this.list = BasicArrayListUtil.getInstance().getImmutableInstance();
        }
    

        public virtual void clear()
        {
        this.list = new BasicArrayListD();
        }
    

        public static ArtificialIntelligenceInterfaceFactoryInterfaceFactory getInstance()
        {
        return ArtificialIntelligenceInterfaceFactoryInterfaceFactory.SINGLETON;
        }
    

        public virtual ArtificialIntelligenceInterfaceFactoryInterface getInstanceFromCollection(ABHashtable hashtable)
        {
        Object typeInteger = ((Object)(hashtable.get(((Object)(BasicAI.ID)))));
        int32 type = JR.intValue(typeInteger);
        ArtificialIntelligenceInterfaceFactoryInterface artificialIntelligenceInterfaceFactoryInterface = ((ArtificialIntelligenceInterfaceFactoryInterface)(Object)(this.list.objectArray[type - 1]));
        return artificialIntelligenceInterfaceFactoryInterface;
        }
    

        public virtual void add(ArtificialIntelligenceInterfaceFactoryInterface artificialIntelligenceInterfaceFactoryInterface)
        {
        this.list.add(artificialIntelligenceInterfaceFactoryInterface);
        }
    }
}

