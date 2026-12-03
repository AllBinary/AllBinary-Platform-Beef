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

    public class AdvertisementCampaign : AdvertisementCampaignInterface
    {
        public HashMap hashMap;
    

        public this(HashMap hashMap)
        {
        this.hashMap = hashMap;
        }
    

        public virtual Object getComponent()
        {
        return null;
        }
    

        public virtual String getName()
        {
        return ((String)(Object)(this.hashMap.get(AdvertisementCampaignData.getInstance().NAME)));
        }
    

        public virtual void setComponentName(String name)
        {
        this.hashMap.put(DynamicObjectData.NAME, name);
        }
    

        public virtual void setName(String name)
        {
        this.hashMap.put(AdvertisementCampaignData.getInstance().NAME, name);
        }
    

        public virtual AdvertisementsInterface search(AdvertisementSearchInterface advertisementSearchInterface)
        {
        return null;
        }
    }
}

