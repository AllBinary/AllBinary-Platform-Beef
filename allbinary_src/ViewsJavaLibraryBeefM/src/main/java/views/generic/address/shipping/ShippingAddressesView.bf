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

    public class ShippingAddressesView : HttpStoreComponentView, DomNodeInterface
    {
        public LogUtil logUtil;
        public HttpServletRequest request;
        public BasicArrayList streetAddressList;

        public void jfields_ShippingAddressesView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_ShippingAddressesView();
        
        TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(this.getTransformInfoInterface()));
        this.request = ((HttpServletRequest)(Object)(httpTransformInfoInterface.getPageContext().getRequest()));
        }
    

        public virtual HttpServletRequest getRequest()
        {
        return this.request;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            Node billingAddressesNode = document.createElement(ShippingAddressData.MULTIPLE);
            int32 size = this.streetAddressList.size();
            for (int32 index = 0; index < size; index++)
            {
                StreetAddress streetAddress = ((StreetAddress)(Object)(this.streetAddressList.get(index)));
                billingAddressesNode.appendChild(streetAddress.toXmlNode(document));
            }
            billingAddressesNode.appendChild(ModDomHelper.createNameValueNodes(document, StreetAddressData.NUMBEROFADDRESSES, JR.toString(JR.boxInteger(this.streetAddressList.size()))));
            return billingAddressesNode;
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
    

        public virtual void addDomNodeInterfaces()
        {
        this.addDomNodeInterface(((DomNodeInterface)(Object)(this)));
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

