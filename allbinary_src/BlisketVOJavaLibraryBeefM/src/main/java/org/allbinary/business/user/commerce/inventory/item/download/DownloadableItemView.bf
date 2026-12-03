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

    public class DownloadableItemView : DomNodeInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public DownloadableItem downloadableItem;

        public void jfields_DownloadableItemView()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(DownloadableItem downloadableItem)
        {
            this.jfields_DownloadableItemView();
        this.downloadableItem = downloadableItem;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING))
        {
            this.logUtil.putF(this.commonStrings.START, this, "toXmlNode");
        }
        HashMap hashMap = this.downloadableItem.toHashMap();
        int64 totalTime = this.downloadableItem.getValidTime().longValue();
        Calendar calendar = Calendar.getInstance();
        int32 year = calendar.get(Calendar.YEAR);
        int32 month = calendar.get(Calendar.MONTH);
        int32 day = calendar.get(Calendar.DAY_OF_MONTH);
        int32 hour = calendar.get(Calendar.HOUR);
        int32 minute = calendar.get(Calendar.MINUTE);
        int32 second = calendar.get(Calendar.SECOND);
        calendar.setTimeInMillis(calendar.getTimeInMillis() + totalTime);
        int32 yearDelta = calendar.get(Calendar.YEAR);
        int32 monthDelta = calendar.get(Calendar.MONTH);
        int32 dayDelta = calendar.get(Calendar.DAY_OF_MONTH);
        int32 hourDelta = calendar.get(Calendar.HOUR);
        int32 minuteDelta = calendar.get(Calendar.MINUTE);
        int32 secondDelta = calendar.get(Calendar.SECOND);
        hashMap.put(DownloadItemData.VALID_TIME_YEARS, JInteger.valueOf(yearDelta - year));
        hashMap.put(DownloadItemData.VALID_TIME_MONTHS, JInteger.valueOf(monthDelta - month));
        hashMap.put(DownloadItemData.VALID_TIME_DAYS, JInteger.valueOf(dayDelta - day));
        hashMap.put(DownloadItemData.VALID_TIME_HOURS, JInteger.valueOf(hourDelta - hour));
        hashMap.put(DownloadItemData.VALID_TIME_MINUTES, JInteger.valueOf(minuteDelta - minute));
        hashMap.put(DownloadItemData.VALID_TIME_SECONDS, JInteger.valueOf(secondDelta - second));
        Set keySet = hashMap.keySet();
        Node node = document.createElement(DownloadItemData.NAME);
        StringUtil stringUtil = StringUtil.getInstance();
        Object[] nameArray = keySet.toArray();
        int32 size = ((int32)nameArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            String name = ((String)(Object)(nameArray[index]));
            String value = ((String)(Object)(hashMap.get(name)));
            value = stringUtil.getNonNull(value);
            node.appendChild(ModDomHelper.createNameValueNodes(document, name, value));
        }
        return node;
        }
    

        public virtual Document toXmlDoc()
        {
        return null;
        }
    

        public virtual String view()
        {
        return null;
        }
    }
}

