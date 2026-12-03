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

    public class TransformInfoHttpFactory
    {
    

        public this()
        {
        }
    

        public static TransformInfoInterface getInstance(HashMap propertiesHashMap, PageContext pageContext)
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            WeblisketSession weblisketSession = new WeblisketSession(propertiesHashMap, pageContext);
            if (!(StringValidationUtil.getInstance().isEmpty(weblisketSession.getStoreName())))
            {
                StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(weblisketSession.getStoreName());
                if (storeFrontInterface != null)
                {
                    return ((TransformInfoInterface)(Object)(new TransformInfoHttpStore(storeFrontInterface, propertiesHashMap, pageContext)));
                }
                else
                {
                    { JR.Throw(new JException(JR.cat("No StoreFront with: ", JR.str(weblisketSession.getStoreName())))); return default; }
                }
            }
            else
            {
                return ((TransformInfoInterface)(Object)(new TransformInfoHttpContext(propertiesHashMap, pageContext)));
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORYERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                logUtil.put(commonStrings.EXCEPTION, "TransformInfoFactory", commonStrings.GET_INSTANCE, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

