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

    public class UserNameOrderHistoryTag : StoreValidationTransformTag
    {
        public String status;
    

        public this() : base()
        {
        
        }
    

        public virtual void setStatus(String value)
        {
        this.status = value;
        }
    

        public override int32 doStartTag()
        {
        {
            this.setName("Range Order History View");
            this.setObjectFile("views.admin.orderhistory.UserNameOrderHistoryView");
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
            return UserNameOrderHistoryTag.SKIP_BODY;
        }
        }
    }
}

