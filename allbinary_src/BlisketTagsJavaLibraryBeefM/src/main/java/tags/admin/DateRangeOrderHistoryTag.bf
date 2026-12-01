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

    public class DateRangeOrderHistoryTag : StoreValidationTransformTag
    {
        public LogUtil logUtil;
        public String status;

        public void jfields_DateRangeOrderHistoryTag()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this() : base()
        {
            this.jfields_DateRangeOrderHistoryTag();
        
        }
    

        public virtual void setStatus(String value)
        {
        this.status = value;
        }
    

        public override int32 doStartTag()
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().JSPTAG))
            {
                this.logUtil.putF("Tag Start", this, this.tagStrings.DO_START_TAG);
            }
            this.setName("Range Order History View");
            this.setObjectFile("views.admin.orderhistory.DateRangeOrderHistoryView");
            if (this.getCommand() != null)
            {
                if (JString.compareTo(this.getCommand(), GLOBALS2.VIEW) == 0)
                {
                }
                else
                {
                    { JR.Throw(new JException(JR.cat("No Such View Command: ", JR.str(this.getCommand())))); return default; }
                }
                return base.doStartTag();
            }
            { JR.Throw(new JException("Command Null")); return default; }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return DateRangeOrderHistoryTag.SKIP_BODY;
        }
        }
    }
}

