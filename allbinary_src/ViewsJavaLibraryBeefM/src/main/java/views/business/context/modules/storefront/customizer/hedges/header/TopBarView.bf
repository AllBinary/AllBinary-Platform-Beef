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

    public class TopBarView : HttpStoreComponentView, DomNodeInterface
    {
        public LogUtil logUtil;
        public HeadingValidation heading;

        public void jfields_TopBarView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_TopBarView();
        
        }
    

        public virtual void addDomNodeInterfaces()
        {
        this.addDomNodeInterface(((DomNodeInterface)(Object)(this)));
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            return this.heading.toXmlNode(document);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public override String view()
        {
        {
            this.addDomNodeInterfaces();
            return base.view();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    }
}

