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

    public class InventoryView : HttpStoreComponentView, DomNodeInterface
    {
        public LogUtil logUtil;

        public void jfields_InventoryView()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_InventoryView();
        
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF("Starting", this, "toXmlNode");
            }
            InventoryEntity inventoryEntityInterface = InventoryEntityFactory.getInstance().getInventoryEntityInstance();
            Node inventoryNode = document.createElement(InventoryData.INVENTORY);
            BasicArrayList itemVector = inventoryEntityInterface.getItems(StoreFrontFactory.getInstance(this.getTransformInfoInterface().getStoreName()));
            inventoryNode.appendChild(ModDomHelper.createNameValueNodes(document, SearchData.TOTAL_NUMBER_ITEMS_ON_THIS_PAGE, JR.toString(JR.boxInteger(itemVector.size()))));
            int32 size = itemVector.size();
            for (int32 index = 0; index < size; index++)
            {
                ItemInterface itemInterface = ((ItemInterface)(Object)(itemVector.get(index)));
                if (itemInterface != null)
                {
                    Node node = new BasicItemView(itemInterface, new BasicArrayListD()).toXmlNode(document);
                    inventoryNode.appendChild(node);
                }
                else
                {
                    this.logUtil.putF("Inventory", this, "toXmlNode");
                }
            }
            return inventoryNode;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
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
            String error = "Failed to view Inventory";
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            return error;
        }
        }
    }
}

