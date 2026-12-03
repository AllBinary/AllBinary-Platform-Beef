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

    public class DownloadableInventoryItemView : HttpStoreComponentView, RequestMapInterface
    {
        public LogUtil logUtil;
        public BasicItemData basicItemData;
        public HttpServletRequest request;
        public String id;
        public ItemInterface itemInterface;
        public DownloadableItem downloadableItem;
        public HashMap requestHashMap;
        public static int32 TYPE_ID;

        static this()
        {
            DownloadableInventoryItemView.TYPE_ID = 11;
        }

        public void jfields_DownloadableInventoryItemView()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_DownloadableInventoryItemView();
        
        this.request = ((HttpServletRequest)(Object)(this.getPageContext().getRequest()));
        this.getFormData();
        }
    

        public this(TransformInfoInterface transformInfoInterface, String empty) : base(transformInfoInterface)
        {
            this.jfields_DownloadableInventoryItemView();
        
        this.request = ((HttpServletRequest)(Object)(this.getPageContext().getRequest()));
        }
    

        public override int32 getTypeId()
        {
        return DownloadableInventoryItemView.TYPE_ID;
        }
    

        public void getFormData()
        {
        this.setRequestHashMap(new MultipartRequestParams(this.request).toHashMap());
        this.id = ((String)(Object)(this.getRequestHashMap().get(this.basicItemData.ID)));
        }
    

        public virtual void addDomNodeInterfaces()
        {
        BasicArrayList vector = new BasicArrayListD();
        if (this.downloadableItem != null)
        {
            vector.add(new DownloadableItemView(this.downloadableItem));
        }
        this.addDomNodeInterface(new BasicItemView(this.itemInterface, vector));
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
    

        public virtual void processFile(FileItem fileItem)
        {
        String fileName = fileItem.getName();
        String fullPath = this.getItemFilePath();
        AbFile itemResourceFile = AbFile.createAbFile(fullPath);
        itemResourceFile.mkdir();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(fullPath);
        stringBuffer.append_(fileName);
        this.logUtil.putF(JR.cat("FileName: ", JR.str(fileName)), this, "processFile()");
        AbFile file = AbFile.createAbFile(JR.toString(stringBuffer));
        this.logUtil.putF(file.getPath(), this, "processFiles()");
        file.createNewFile();
        int8[] byteArray = fileItem.get();
        FileUtil.getInstance().write(new ByteArrayInputStream(byteArray), file);
        }
    

        public virtual void unzip(FileItem fileItem)
        {
        String fileName = fileItem.getName();
        String fullPath = this.getItemFilePath();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(fullPath);
        stringBuffer.append_(fileName);
        this.logUtil.putF(JR.cat("FileName: ", JR.str(fileName)), this, "unzip()");
        AbFile file = AbFile.createAbFile(JR.toString(stringBuffer));
        this.logUtil.putF(file.getPath(), this, "unzip()");
        ZipFileUtil.getInstance().unzip(fullPath, file, fileName);
        }
    

        public String getItemFilePath()
        {
        StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(this.getWeblisketSession().getStoreName());
        FilePathData filePathData = FilePathData.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(URLGLOBALS.getWebappPath());
        stringBuffer.append_(storeFrontInterface.getCurrentHostNamePath());
        stringBuffer.append_(this.itemInterface.getCategory());
        stringBuffer.appendchar(filePathData.SEPARATORCHAR);
        stringBuffer.append_(this.itemInterface.getId());
        stringBuffer.appendchar(filePathData.SEPARATORCHAR);
        stringBuffer.append_(this.downloadableItem.getId());
        stringBuffer.appendchar(filePathData.SEPARATORCHAR);
        return JR.toString(stringBuffer);
        }
    

        public void setRequestHashMap(HashMap requestHashMap)
        {
        this.requestHashMap = requestHashMap;
        }
    

        public virtual HashMap getRequestHashMap()
        {
        return this.requestHashMap;
        }
    

        public virtual DownloadableItem getDownloadableItem()
        {
        return this.downloadableItem;
        }
    }
}

