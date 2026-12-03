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

    public class AdvertisementCampaigns : AdvertisementCampaignsInterface
    {
        public BasicArrayList advertisementsVector;
    

        public this(BasicArrayList vector)
        {
        this.advertisementsVector = this.advertisementsVector;
        }
    

        public virtual void add(AdvertisementInterface advertisementInterface)
        {
        this.advertisementsVector.add(advertisementInterface);
        }
    

        public virtual AdvertisementInterface get(int32 index)
        {
        return ((AdvertisementInterface)(Object)(this.advertisementsVector.get(index)));
        }
    

        public virtual int32 size()
        {
        return this.advertisementsVector.size();
        }
    

        public virtual bool isEnabled()
        {
        return true;
        }
    

        public virtual AdvertisementsInterface search(AdvertisementSearchInterface advertisementSearchInterface)
        {
        return null;
        }
    }
}

