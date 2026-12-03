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

    public class InventoryItemView : HttpStoreComponentView, RequestMapInterface
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public HttpServletRequest request;
        public String imageFileName;
        public MediaData mediaData;
        public ItemInterface itemInterface;
        public BasicArrayList downloadableItemVector;
        public HashMap requestHashMap;
        public static int32 TYPE_ID;

        static this()
        {
            InventoryItemView.TYPE_ID = 10;
        }

        public void jfields_InventoryItemView()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_InventoryItemView();
        
        this.request = ((HttpServletRequest)(Object)(this.getPageContext().getRequest()));
        this.getFormData();
        }
    

        public this(TransformInfoInterface transformInfoInterface, String empty) : base(transformInfoInterface)
        {
            this.jfields_InventoryItemView();
        
        this.request = ((HttpServletRequest)(Object)(this.getPageContext().getRequest()));
        }
    

        public override int32 getTypeId()
        {
        return InventoryItemView.TYPE_ID;
        }
    

        public void getFormData()
        {
        this.setRequestHashMap(new MultipartRequestParams(this.request).toHashMap());
        Object imageFileItemObject = this.getRequestHashMap().get(this.basicItemData.IMAGE);
        if (HttpFileUploadUtil.getInstance().isValid(imageFileItemObject))
        {
            FileItem fileItem = ((FileItem)(Object)(imageFileItemObject));
            if ((fileItem != null) && (fileItem.getSize() > 1))
            {
                this.imageFileName = HttpRequestUtil.getInstance().generateFileName(fileItem.getName());
                AbPathData pathData = AbPathData.getInstance();
                PathUtil pathUtil = PathUtil.getInstance();
                this.mediaData = MediaData.get(pathData.getExtension(this.imageFileName));
                this.imageFileName = pathUtil.getWithoutExtension(this.imageFileName);
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
                {
                    StringMaker stringBuffer = new StringMaker();
                    stringBuffer.append_("Uploaded File Data: ");
                    stringBuffer.append_(this.imageFileName);
                    stringBuffer.append_(" Extension: ");
                    stringBuffer.append_(this.mediaData.getName());
                    this.logUtil.putF(JR.toString(stringBuffer), this, "getFormData()");
                }
            }
        }
        this.itemInterface = ((ItemInterface)(Object)(new BasicItem(this.getRequestHashMap())));
        }
    

        public virtual void addDomNodeInterfaces()
        {
        BasicArrayList vector = new BasicArrayListD();
        DownloadableItem downloadableItem = null;
        int32 size = this.downloadableItemVector.size();
        for (int32 index = 0; index < size; index++)
        {
            downloadableItem = ((DownloadableItem)(Object)(this.downloadableItemVector.get(index)));
            vector.add(new DownloadableItemView(downloadableItem));
        }
        this.addDomNodeInterface(new BasicItemView(this.itemInterface, vector));
        }
    

        public virtual ItemInterface getItemInterface()
        {
        return this.itemInterface;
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
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual void processImageFiles()
        {
        Set set = this.getRequestHashMap().keySet();
        Object[] fieldNameArray = set.toArray();
        int32 size = ((int32)fieldNameArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            String fieldName = ((String)(Object)(fieldNameArray[index]));
            if (JString.compareTo(fieldName, this.basicItemData.IMAGE) == 0)
            {
                StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName());
                InventoryUploadMediaUtil inventoryUploadMediaUtil = new InventoryUploadMediaUtil(storeFrontInterface, this.itemInterface);
                FileItem fileItem = ((FileItem)(Object)(this.getRequestHashMap().get(this.basicItemData.IMAGE)));
                this.itemInterface = inventoryUploadMediaUtil.saveFiles(fileItem.get(), this.imageFileName, this.mediaData);
            }
        }
        }
    

        public void setRequestHashMap(HashMap requestHashMap)
        {
        this.requestHashMap = requestHashMap;
        }
    

        public virtual HashMap getRequestHashMap()
        {
        return this.requestHashMap;
        }
    }
}

