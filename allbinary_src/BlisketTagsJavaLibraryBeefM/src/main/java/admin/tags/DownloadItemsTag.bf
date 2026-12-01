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

    public class DownloadItemsTag : TableTag
    {
    

        public this()
        {
        this.setTagHelperFactory(new DownloadItemsHelperFactory());
        this.setTagRequestHelperFactory(new DownloadItemsRequestHelperFactory());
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
                    }
                    return base.doStartTag();
                }
            }
            return DownloadItemsTag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return DownloadItemsTag.SKIP_BODY;
        }
        }
    }
}

