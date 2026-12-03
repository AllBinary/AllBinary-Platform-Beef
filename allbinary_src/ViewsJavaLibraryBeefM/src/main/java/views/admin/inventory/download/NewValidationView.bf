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

    public class NewValidationView : DownloadableInventoryItemView, ValidationComponentInterface
    {
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface, StringUtil.getInstance().EMPTY_STRING)
        {
        
        this.itemInterface = ((ItemInterface)(Object)(new BasicItem()));
        this.downloadableItem = new DownloadableItem(this.itemInterface.getId());
        }
    

        public virtual Object isValid()
        {
        {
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
        return "Error Creating New Downloadable Item";
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

