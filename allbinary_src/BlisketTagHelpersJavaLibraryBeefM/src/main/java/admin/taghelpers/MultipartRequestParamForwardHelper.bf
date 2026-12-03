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

    public class MultipartRequestParamForwardHelper
    {
        public LogUtil logUtil;
        public PageContext pageContext;
        public RequestMapInterface requestMapInterface;
        public String page;
        public String command;
        public BasicArrayList paramVector;

        public void jfields_MultipartRequestParamForwardHelper()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HelperTag parentHelperTag, String page, String command, BasicArrayList paramVector, PageContext pageContext)
        {
            this.jfields_MultipartRequestParamForwardHelper();
        this.pageContext = pageContext;
        this.page = page;
        this.command = command;
        this.paramVector = paramVector;
        this.requestMapInterface = InventoryItemViewParentTagHelper.getInstance().getRequestMapInterface(parentHelperTag);
        }
    

        public virtual void forward()
        {
        {
            if (this.shouldForward())
            {
                String params_ = this.getParams();
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_(this.page);
                stringBuffer.append_(params_);
                this.pageContext.forward(JR.toString(stringBuffer));
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(commonStrings.EXCEPTION, this, "forward()", e);
            }
        }
        }
    

        public String getParams()
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        String AMP = commonSeps.AMPERSAND;
        String QUESTION = commonSeps.QUESTION;
        String EQUALS = commonSeps.EQUALS;
        HashMap hashMap = this.requestMapInterface.getRequestHashMap();
        StringMaker stringBuffer = new StringMaker();
        int32 size = this.paramVector.size();
        for (int32 index = 0; index < size; index++)
        {
            String key = ((String)(Object)(this.paramVector.get(index)));
            String value = ((String)(Object)(hashMap.get(key)));
            if (index != 0)
            {
                stringBuffer.append_(AMP);
            }
            else
            {
                stringBuffer.append_(QUESTION);
            }
            stringBuffer.append_(key);
            stringBuffer.append_(EQUALS);
            stringBuffer.append_(value);
        }
        return JR.toString(stringBuffer);
        }
    

        public bool shouldForward()
        {
        HashMap hashMap = this.requestMapInterface.getRequestHashMap();
        String requestCommand = ((String)(Object)(hashMap.get(GLOBALS2.ADMINCOMMAND)));
        if (StringValidationUtil.getInstance().isEmpty(this.command) || ((!(StringValidationUtil.getInstance().isEmpty(requestCommand))) && (JString.compareTo(this.command, requestCommand) == 0)))
        {
            return true;
        }
        return false;
        }
    }
}

