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

    public class DeleteFileValidationView : DownloadableInventoryItemView, ValidationComponentInterface
    {
        public String downloadItemId;
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface, StringUtil.getInstance().EMPTY_STRING)
        {
        
        this.getFormData();
        }
    

        public override void getFormData()
        {
        HashMap hashMap = new RequestParams(this.request).toHashMap();
        if (hashMap == null)
        {
            { JR.Throw(new JException("No Request Params Found")); return; }
        }
        this.id = ((String)(Object)(hashMap.get(this.basicItemData.ID)));
        this.downloadItemId = ((String)(Object)(hashMap.get(DownloadItemData.ID)));
        }
    

        public virtual Object isValid()
        {
        {
            if ((this.id == null) || (!(StringValidationUtil.getInstance().isNumber(this.id))))
            {
                return false;
            }
            InventoryEntity inventoryEntity = InventoryEntityFactory.getInstance().getInventoryEntityInstance();
            this.itemInterface = inventoryEntity.getItem(this.id);
            if (this.itemInterface == null)
            {
                return false;
            }
            DownloadItemsEntity downloadItemsEntity = DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance();
            BasicArrayList vector = downloadItemsEntity.getForItem(this.id, this.downloadItemId);
            if (vector.size() != 1)
            {
                return false;
            }
            return true;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return false;
        }
        }
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public virtual String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            if ((this.id == null) || (!(StringValidationUtil.getInstance().isNumber(this.id))))
            {
                stringBuffer.append_("Id is not valid.<br />");
            }
            if (InventoryEntityFactory.getInstance().getInventoryEntityInstance().getItem(this.id) == null)
            {
                stringBuffer.append_("Item does not exist.<br />");
            }
            DownloadItemsEntity downloadItemsEntity = DownloadItemsEntityFactory.getInstance().getDownloadItemsEntityInstance();
            BasicArrayList vector = downloadItemsEntity.getForItem(this.id, this.downloadItemId);
            if (vector.size() == 0)
            {
                stringBuffer.append_("DownloadItem does not exist.<br />");
            }
            if (vector.size() > 1)
            {
                stringBuffer.append_("To Many DownloadItems exist.<br />");
            }
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            return "Unkown Validation Error.<br />";
        }
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

