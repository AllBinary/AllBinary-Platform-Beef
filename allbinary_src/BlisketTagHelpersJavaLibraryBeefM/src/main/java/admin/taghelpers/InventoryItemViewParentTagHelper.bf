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

    public class InventoryItemViewParentTagHelper
    {
        public static InventoryItemViewParentTagHelper instance;

        static this()
        {
            InventoryItemViewParentTagHelper.instance = new InventoryItemViewParentTagHelper();
        }

        public this()
        {
        }
    

        public static InventoryItemViewParentTagHelper getInstance()
        {
        return InventoryItemViewParentTagHelper.instance;
        }
    

        public virtual InventoryItemView getInventoryItemView(HelperTag inventoryTag)
        {
        if (inventoryTag != null)
        {
            this.checkForValidationViewHelper(inventoryTag.getHelper());
            ValidationViewHelper validationViewHelper = ((ValidationViewHelper)(Object)(inventoryTag.getHelper()));
            TransformInterface viewObject = validationViewHelper.getViewObject();
            if (viewObject.getTypeId() != InventoryItemView.TYPE_ID)
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Must have ");
                stringBuffer.append_("InventoryItemView and not: ");
                stringBuffer.append_(JR.getClass(inventoryTag.getHelper()));
                { JR.Throw(new JException(JR.toString(stringBuffer))); return default; }
            }
            return ((InventoryItemView)(Object)(viewObject));
        }
        else
        {
            { JR.Throw(new JException("Must have parent tag.")); return default; }
        }
        }
    

        public virtual DownloadableInventoryItemView getDownloadableInventoryItemView(HelperTag inventoryTag)
        {
        if (inventoryTag != null)
        {
            this.checkForValidationViewHelper(inventoryTag.getHelper());
            ValidationViewHelper validationViewHelper = ((ValidationViewHelper)(Object)(inventoryTag.getHelper()));
            TransformInterface viewObject = validationViewHelper.getViewObject();
            if (viewObject.getTypeId() != DownloadableInventoryItemView.TYPE_ID)
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Must have ");
                stringBuffer.append_("DownloadableInventoryItemView and not: ");
                stringBuffer.append_(JR.getClass(inventoryTag.getHelper()));
                { JR.Throw(new JException(JR.toString(stringBuffer))); return default; }
            }
            return ((DownloadableInventoryItemView)(Object)(viewObject));
        }
        else
        {
            { JR.Throw(new JException("Must have parent tag.")); return default; }
        }
        }
    

        public virtual RequestMapInterface getRequestMapInterface(HelperTag inventoryTag)
        {
        if (inventoryTag != null)
        {
            this.checkForValidationViewHelper(inventoryTag.getHelper());
            ValidationViewHelper validationViewHelper = ((ValidationViewHelper)(Object)(inventoryTag.getHelper()));
            TransformInterface viewObject = validationViewHelper.getViewObject();
            if ((viewObject.getTypeId() != InventoryItemView.TYPE_ID) && (viewObject.getTypeId() != DownloadableInventoryItemView.TYPE_ID))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Must have ");
                stringBuffer.append_("specific TYPE_ID and not: ");
                stringBuffer.append_(JR.getClass(inventoryTag.getHelper()));
                { JR.Throw(new JException(JR.toString(stringBuffer))); return default; }
            }
            return ((RequestMapInterface)(Object)(viewObject));
        }
        else
        {
            { JR.Throw(new JException("Must have parent tag.")); return default; }
        }
        }
    

        public virtual void checkForValidationViewHelper(Object helperObject)
        {
        if (!(((helperObject is ValidationViewHelper))))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Must have ");
            stringBuffer.append_("ValidationViewHelper");
            stringBuffer.append_("and not: ");
            stringBuffer.append_(JR.getClass(helperObject));
            { JR.Throw(new JException(JR.toString(stringBuffer))); return; }
        }
        }
    }
}

