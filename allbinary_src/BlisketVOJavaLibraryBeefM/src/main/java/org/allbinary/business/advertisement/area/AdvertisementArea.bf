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

    public class AdvertisementArea : AdvertisementAreaInterface
    {
        public String name;
        public String storeName;
        public String description;
        public AdvertisementAreaConstraintsInterface advertisementAreaConstraintsInterface;
        public String campaign;
    

        public this(HashMap hashMap)
        {
        this.name = ((String)(Object)(hashMap.get(AdvertisementAreaData.getInstance().NAME)));
        this.storeName = ((String)(Object)(hashMap.get(StoreFrontData.getInstance().NAME)));
        this.description = ((String)(Object)(hashMap.get(AdvertisementAreaData.getInstance().DESCRIPTION)));
        String constraintsDomString = ((String)(Object)(hashMap.get(AdvertisementAreaData.getInstance().CONSTRAINTS)));
        Document document = DomDocumentHelper.create(constraintsDomString);
        this.advertisementAreaConstraintsInterface = new AdvertisementAreaConstraints(document);
        this.campaign = ((String)(Object)(hashMap.get(AdvertisementCampaignData.getInstance().NAME)));
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getStoreName()
        {
        return this.storeName;
        }
    

        public virtual String getDescription()
        {
        return this.description;
        }
    

        public virtual AdvertisementAreaConstraintsInterface getConstraints()
        {
        return this.advertisementAreaConstraintsInterface;
        }
    

        public virtual String getCampaign()
        {
        return this.campaign;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public virtual void setStoreName(String storeName)
        {
        this.storeName = storeName;
        }
    

        public virtual void setDescription(String description)
        {
        this.description = description;
        }
    

        public virtual void setConstraints(AdvertisementAreaConstraintsInterface advertisementConstraintsInterface)
        {
        this.advertisementAreaConstraintsInterface = this.advertisementAreaConstraintsInterface;
        }
    

        public virtual void setCampaign(String campaign)
        {
        this.campaign = campaign;
        }
    }
}

