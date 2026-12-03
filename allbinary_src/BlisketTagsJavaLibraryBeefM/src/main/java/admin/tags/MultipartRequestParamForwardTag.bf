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

    public class MultipartRequestParamForwardTag : CustomTagSupport
    {
        public String page;
        public String command;
        public BasicArrayList paramVector;

        public this()
        {
        }
    

        public virtual void setPage(String page)
        {
        this.page = page;
        }
    

        public virtual void setCommand(String command)
        {
        this.command = command;
        }
    

        public virtual void setParamVector(BasicArrayList paramVector)
        {
        this.paramVector = paramVector;
        }
    

        public virtual int32 doStartTag()
        {
        {
            HelperTag parentTag = ((HelperTag)(Object)(this.getParent()));
            ParentInventoryTagHelper.getInstance().isValid(this, parentTag);
            HashMap hashMap = StdUtil.getInstance().createHashMap();
            hashMap.put(AbTagData.PARENT, parentTag);
            MultipartRequestParamForwardHelper multipartRequestParamForwardHelper = new MultipartRequestParamForwardHelper(parentTag, this.page, this.command, this.paramVector, this.pageContext);
            multipartRequestParamForwardHelper.forward();
            return Tag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            LicensingException e = (LicensingException)(JR.jcaught);
            AbResponseHandler.sendJspTagLicensingRedirect(this.pageContext, e);
            return Tag.SKIP_BODY;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            AbResponseHandler.sendJspTagRedirect(this.pageContext, e);
            return Tag.SKIP_BODY;
        }
        }
    }
}

