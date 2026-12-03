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

    public class AdvertisementCampaignInternalEntityFactory
    {
        public const String CLASSNAME = "org.allbinary.data.tables.AdvertisementCampaignEntity";
    

        public this()
        {
        }
    

        public static AdvertisementCampaignInternalEntityInterface getInstance()
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            return ((AdvertisementCampaignInternalEntityInterface)(Object)(new AdvertisementCampaignInternalEntity()));
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, "AdvertisementCampaignEntityFactory", commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
        }
    }
}

