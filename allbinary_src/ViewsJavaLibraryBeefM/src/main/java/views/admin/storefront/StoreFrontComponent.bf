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

    public class StoreFrontComponent : HttpStoreComponentView
    {
        public LogUtil logUtil;
        public StoreFrontInterface newStoreFrontInterface;

        public void jfields_StoreFrontComponent()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_StoreFrontComponent();
        
        this.newStoreFrontInterface = ((StoreFrontInterface)(Object)(new StoreFront(((HttpServletRequest)(Object)(this.getPageContext().getRequest())))));
        if (this.newStoreFrontInterface.getName() == null)
        {
            this.newStoreFrontInterface.setName(this.getWeblisketSession().getStoreName());
        }
        }
    

        public override String view()
        {
        {
            return base.view();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

