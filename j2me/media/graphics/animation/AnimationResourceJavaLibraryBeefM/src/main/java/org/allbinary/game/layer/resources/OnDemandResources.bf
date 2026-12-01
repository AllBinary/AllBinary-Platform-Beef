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

    public class OnDemandResources
    {
        public LogUtil logUtil;
        public static OnDemandResources NULL_ON_DEMAND_RESOURCES;

        static this()
        {
            OnDemandResources.NULL_ON_DEMAND_RESOURCES = new OnDemandResources();
        }

        public void jfields_OnDemandResources()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_OnDemandResources();
        }
    

        public virtual void waitFor()
        {
        }
    

        public virtual void init()
        {
        }
    

        public virtual int32 initAt(ImageCache imageCache, BaseResourceAnimationInterfaceFactoryInterfaceFactory resourceAnimationInterfaceFactoryInterfaceFactory, int32 portion, String loadingString, int32 index)
        {
        return 0;
        }
    }
}

