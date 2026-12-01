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

    public class AcceptableResponseGenerator
    {
        public LogUtil logUtil;
        public static AcceptableResponseGenerator instance;

        static this()
        {
            AcceptableResponseGenerator.instance = new AcceptableResponseGenerator();
        }

        public void jfields_AcceptableResponseGenerator()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static AcceptableResponseGenerator getInstance()
        {
        return AcceptableResponseGenerator.instance;
        }
    

        public this()
        {
            this.jfields_AcceptableResponseGenerator();
        }
    

        public virtual String get(HttpServletRequest httpServletRequest)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        {
            AcceptableResponseUtil acceptableResponseUtil = AcceptableResponseUtil.getInstance();
            String acceptable = httpServletRequest.getHeader("accept");
            String result = acceptableResponseUtil.getTagName(0);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTP))
            {
                this.logUtil.putF(JR.cat("Request Type: ", JR.str(acceptable)), this, commonStrings.GET);
            }
            if (acceptable != null)
            {
                int32 size = acceptableResponseUtil.size();
                for (int32 index = 0; index < size; index++)
                {
                    if (JString.compareTo(acceptable, acceptableResponseUtil.get(index)) == 0)
                    {
                        result = acceptableResponseUtil.getTagName(index);
                    }
                }
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTP))
            {
                this.logUtil.putF(JR.cat("Response Type: ", JR.str(result)), this, commonStrings.GET);
            }
            return result;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPERROR))
            {
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET, e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

