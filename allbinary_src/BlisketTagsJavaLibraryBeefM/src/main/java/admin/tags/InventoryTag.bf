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

    public class InventoryTag : TableTag
    {
        public String storeName;
    

        public this() : base()
        {
        
        this.setTagHelperFactory(new InventoryHelperFactory());
        this.setTagRequestHelperFactory(new InventoryRequestHelperFactory());
        }
    

        public virtual void setStoreName(String value)
        {
        this.storeName = value;
        }
    

        public override int32 doStartTag()
        {
        {
            if (this.isEnabled())
            {
                if (this.getCommand() != null)
                {
                    if ((((JString.compareTo(this.getCommand(), GLOBALS2.BACKUP) != 0) && (JString.compareTo(this.getCommand(), GLOBALS2.RESTORE) != 0)) && (JString.compareTo(this.getCommand(), this.commonStrings.CREATE) != 0)) && (JString.compareTo(this.getCommand(), this.commonStrings.DROP) != 0))
                    {
                        Tag parentTag = this.getParent();
                        ParentInventoryTagHelper.getInstance().isValid(this, parentTag);
                        this.getPropertiesHashMap().put(AbTagData.PARENT, parentTag);
                        this.getPropertiesHashMap().put(StoreFrontData.getInstance().NAME, this.storeName);
                    }
                    return base.doStartTag();
                }
            }
            return InventoryTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return InventoryTag.SKIP_BODY;
        }
        }
    }
}

