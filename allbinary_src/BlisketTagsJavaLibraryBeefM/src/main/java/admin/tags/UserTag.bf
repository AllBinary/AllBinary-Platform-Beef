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

    public class UserTag : TableTag
    {
        public String role;
        public String enable;
    

        public this()
        {
        this.setTagHelperFactory(new UserHelperFactory());
        this.setTagRequestHelperFactory(new UserHelperFactory());
        }
    

        public virtual void setRole(String value)
        {
        this.role = value;
        this.getPropertiesHashMap().put(UserRoleData.NAME, this.role);
        }
    

        public virtual void setEnable(String value)
        {
        this.enable = value;
        this.getPropertiesHashMap().put(EntryData.getInstance().ENABLE, this.enable);
        }
    

        public override int32 doStartTag()
        {
        {
            if (this.isEnabled())
            {
                return base.doStartTag();
            }
            return UserTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return UserTag.SKIP_BODY;
        }
        }
    }
}

