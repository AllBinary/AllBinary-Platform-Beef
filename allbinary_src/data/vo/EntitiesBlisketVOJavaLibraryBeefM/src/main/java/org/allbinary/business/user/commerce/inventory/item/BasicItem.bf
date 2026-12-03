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

    public class BasicItem : ItemInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public BasicItemData basicItemData;
        public String itemId;
        public String number;
        public String inBaskets;
        public String weight;
        public String enabled;
        public String newOrUsed;
        public String summary;
        public String distributor;
        public String idUsedByDistributor;
        public String producedBy;
        public String productionDate;
        public String startProductionDate;
        public String description;
        public String keywords;
        public String category;
        public String type;
        public String smallImage;
        public String mediumImage;
        public String largeImage;
        public Money price;
        public String comment;
        public String customs;
        public String downloads;
        public String groups;
        public String options;
        public String permissions;
        public String specials;
        public bool downloadable;
        public String timeEntered;
        public String lastModified;

        public void jfields_BasicItem()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.basicItemData = BasicItemData.getInstance();
        }
    

        public this(HashMap itemHashMap)
        {
            this.jfields_BasicItem();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING))
        {
            this.logUtil.putF(this.commonStrings.START, this, "Constructor(HashMap)");
        }
        this.itemId = ((String)(Object)(itemHashMap.get(this.basicItemData.ID)));
        this.number = ((String)(Object)(itemHashMap.get(this.basicItemData.NUMBER)));
        this.inBaskets = ((String)(Object)(itemHashMap.get(this.basicItemData.INBASKETS)));
        this.weight = ((String)(Object)(itemHashMap.get(this.basicItemData.WEIGHT)));
        this.enabled = ((String)(Object)(itemHashMap.get(EntryData.getInstance().ENABLE)));
        this.newOrUsed = ((String)(Object)(itemHashMap.get(this.basicItemData.NEWORUSED)));
        this.summary = ((String)(Object)(itemHashMap.get(this.basicItemData.SUMMARY)));
        this.distributor = ((String)(Object)(itemHashMap.get(this.basicItemData.DISTRIBUTOR)));
        this.idUsedByDistributor = ((String)(Object)(itemHashMap.get(this.basicItemData.IDUSEDBYDISTRIBUTOR)));
        this.producedBy = ((String)(Object)(itemHashMap.get(this.basicItemData.PRODUCEDBY)));
        this.productionDate = ((String)(Object)(itemHashMap.get(this.basicItemData.PRODUCTIONDATE)));
        this.startProductionDate = ((String)(Object)(itemHashMap.get(this.basicItemData.STARTPRODUCTIONDATE)));
        this.description = ((String)(Object)(itemHashMap.get(this.basicItemData.DESCRIPTION)));
        this.keywords = ((String)(Object)(itemHashMap.get(this.basicItemData.KEYWORDS)));
        this.category = ((String)(Object)(itemHashMap.get(this.basicItemData.CATEGORY)));
        this.type = ((String)(Object)(itemHashMap.get(this.basicItemData.TYPE)));
        this.smallImage = ((String)(Object)(itemHashMap.get(this.basicItemData.SMALLIMAGE)));
        this.mediumImage = ((String)(Object)(itemHashMap.get(this.basicItemData.MEDIUMIMAGE)));
        this.largeImage = ((String)(Object)(itemHashMap.get(this.basicItemData.LARGEIMAGE)));
        this.timeEntered = ((String)(Object)(itemHashMap.get(EntryData.getInstance().TIMECREATED)));
        this.lastModified = ((String)(Object)(itemHashMap.get(EntryData.getInstance().LASTMODIFIED)));
        this.price = new Money(((String)(Object)(itemHashMap.get(this.basicItemData.PRICE))));
        this.comment = ((String)(Object)(itemHashMap.get(this.basicItemData.COMMENT)));
        this.customs = ((String)(Object)(itemHashMap.get(this.basicItemData.CUSTOMS)));
        this.setDownloads(((String)(Object)(itemHashMap.get(this.basicItemData.DOWNLOADS))));
        this.groups = ((String)(Object)(itemHashMap.get(this.basicItemData.GROUPS)));
        this.options = ((String)(Object)(itemHashMap.get(this.basicItemData.OPTIONS)));
        this.permissions = ((String)(Object)(itemHashMap.get(this.basicItemData.PERMISSIONS)));
        this.specials = ((String)(Object)(itemHashMap.get(this.basicItemData.SPECIALS)));
        }
    

        public this()
        {
            this.jfields_BasicItem();
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        }
        String EMPTY = StringUtil.getInstance().EMPTY_STRING;
        this.itemId = new ProductIdGenerator().getNext();
        this.number = CommonPhoneStrings.getInstance().ZERO;
        this.inBaskets = EMPTY;
        this.weight = EMPTY;
        this.enabled = EMPTY;
        this.newOrUsed = EMPTY;
        this.summary = EMPTY;
        this.distributor = EMPTY;
        this.idUsedByDistributor = EMPTY;
        this.producedBy = EMPTY;
        this.productionDate = EMPTY;
        this.startProductionDate = EMPTY;
        this.description = EMPTY;
        this.keywords = EMPTY;
        this.category = EMPTY;
        this.type = EMPTY;
        this.smallImage = EMPTY;
        this.mediumImage = EMPTY;
        this.largeImage = EMPTY;
        this.timeEntered = EMPTY;
        this.lastModified = EMPTY;
        this.price = new Money();
        this.comment = EMPTY;
        this.customs = EMPTY;
        this.setDownloads(EMPTY);
        this.groups = EMPTY;
        this.options = EMPTY;
        this.permissions = EMPTY;
        this.specials = EMPTY;
        }
    

        public virtual void setId(String itemId)
        {
        this.itemId = itemId;
        }
    

        public virtual void setNumber(String number)
        {
        this.number = number;
        }
    

        public virtual void setInBaskets(String value)
        {
        this.inBaskets = value;
        }
    

        public virtual void setWeight(String value)
        {
        this.weight = value;
        }
    

        public virtual void setNewOrUsed(String value)
        {
        this.newOrUsed = value;
        }
    

        public virtual void setSummary(String value)
        {
        this.summary = value;
        }
    

        public virtual void setDistributor(String value)
        {
        this.distributor = value;
        }
    

        public virtual void setIdUsedByDistributor(String value)
        {
        this.idUsedByDistributor = value;
        }
    

        public virtual void setProducedBy(String value)
        {
        this.producedBy = value;
        }
    

        public virtual void setProductionDate(String value)
        {
        this.productionDate = value;
        }
    

        public virtual void setStartProductionDate(String value)
        {
        this.startProductionDate = value;
        }
    

        public virtual void setDescription(String value)
        {
        this.description = value;
        }
    

        public virtual void setKeywords(String value)
        {
        this.keywords = value;
        }
    

        public virtual void setCategory(String value)
        {
        this.category = value;
        }
    

        public virtual void setType(String value)
        {
        this.type = value;
        }
    

        public virtual void setSmallImage(String value)
        {
        this.smallImage = value;
        }
    

        public virtual void setMediumImage(String value)
        {
        this.mediumImage = value;
        }
    

        public virtual void setLargeImage(String value)
        {
        this.largeImage = value;
        }
    

        public virtual void setTimeEntered(String value)
        {
        this.timeEntered = value;
        }
    

        public virtual void setLastModified(String value)
        {
        this.lastModified = value;
        }
    

        public virtual void setPrice(Money value)
        {
        this.price = value;
        }
    

        public virtual void setComment(String value)
        {
        this.comment = value;
        }
    

        public virtual void setCustoms(String value)
        {
        this.customs = value;
        }
    

        public virtual void setDownloads(String value)
        {
        this.downloads = value;
        if (!(StringValidationUtil.getInstance().isEmpty(this.downloads)))
        {
            Object downloadInteger = JInteger.valueOf(this.downloads);
            if (JR.intValue(downloadInteger) != 0)
            {
                this.setDownloadable(true);
            }
        }
        }
    

        public virtual void setGroups(String value)
        {
        this.groups = value;
        }
    

        public virtual void setOptions(String value)
        {
        this.options = value;
        }
    

        public virtual void setPermissions(String value)
        {
        this.permissions = value;
        }
    

        public virtual void setSpecials(String value)
        {
        this.specials = value;
        }
    

        public virtual void setEnabled(String value)
        {
        this.enabled = value;
        }
    

        public virtual String getId()
        {
        return this.itemId;
        }
    

        public virtual String getNumber()
        {
        return this.number;
        }
    

        public virtual String getInBaskets()
        {
        return this.inBaskets;
        }
    

        public virtual String getWeight()
        {
        return this.weight;
        }
    

        public virtual String getNewOrUsed()
        {
        return this.newOrUsed;
        }
    

        public virtual String getSummary()
        {
        return this.summary;
        }
    

        public virtual String getDistributor()
        {
        return this.distributor;
        }
    

        public virtual String getIdUsedByDistributor()
        {
        return this.idUsedByDistributor;
        }
    

        public virtual String getProducedBy()
        {
        return this.producedBy;
        }
    

        public virtual String getProductionDate()
        {
        return this.productionDate;
        }
    

        public virtual String getStartProductionDate()
        {
        return this.startProductionDate;
        }
    

        public virtual String getDescription()
        {
        return this.description;
        }
    

        public virtual String getKeywords()
        {
        return this.keywords;
        }
    

        public virtual String getCategory()
        {
        return this.category;
        }
    

        public virtual String getType()
        {
        return this.type;
        }
    

        public virtual String getSmallImage()
        {
        return this.smallImage;
        }
    

        public virtual String getMediumImage()
        {
        return this.mediumImage;
        }
    

        public virtual String getLargeImage()
        {
        return this.largeImage;
        }
    

        public virtual String getTimeEntered()
        {
        return this.timeEntered;
        }
    

        public virtual String getLastModified()
        {
        return this.lastModified;
        }
    

        public virtual Money getPrice()
        {
        return this.price;
        }
    

        public virtual String getComment()
        {
        return this.comment;
        }
    

        public virtual String getCustoms()
        {
        return this.customs;
        }
    

        public virtual String getDownloads()
        {
        return this.downloads;
        }
    

        public virtual String getGroups()
        {
        return this.groups;
        }
    

        public virtual String getOptions()
        {
        return this.options;
        }
    

        public virtual String getPermissions()
        {
        return this.permissions;
        }
    

        public virtual String getSpecials()
        {
        return this.specials;
        }
    

        public virtual void setDownloadable(bool downloadable)
        {
        this.downloadable = downloadable;
        }
    

        public virtual bool isDownloadable()
        {
        return this.downloadable;
        }
    

        public virtual String getEnabled()
        {
        return this.enabled;
        }
    

        public virtual Money getTotal()
        {
        Money itemTotal = new Money(this.price);
        itemTotal.multiply(JR.intValue(JR.boxInteger(this.number)));
        return itemTotal;
        }
    

        public virtual HashMap toHashMap()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING))
        {
            this.logUtil.putF(this.commonStrings.START, this, "toHashMap");
        }
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(this.basicItemData.ID, this.itemId);
        hashMap.put(this.basicItemData.NUMBER, this.number);
        hashMap.put(this.basicItemData.INBASKETS, this.inBaskets);
        hashMap.put(this.basicItemData.WEIGHT, this.weight);
        hashMap.put(EntryData.getInstance().ENABLE, this.enabled);
        hashMap.put(this.basicItemData.NEWORUSED, this.newOrUsed);
        hashMap.put(this.basicItemData.SUMMARY, this.summary);
        hashMap.put(this.basicItemData.DISTRIBUTOR, this.distributor);
        hashMap.put(this.basicItemData.IDUSEDBYDISTRIBUTOR, this.idUsedByDistributor);
        hashMap.put(this.basicItemData.PRODUCEDBY, this.producedBy);
        hashMap.put(this.basicItemData.PRODUCTIONDATE, this.productionDate);
        hashMap.put(this.basicItemData.STARTPRODUCTIONDATE, this.startProductionDate);
        hashMap.put(this.basicItemData.DESCRIPTION, this.description);
        hashMap.put(this.basicItemData.KEYWORDS, this.keywords);
        hashMap.put(this.basicItemData.CATEGORY, this.category);
        hashMap.put(this.basicItemData.TYPE, this.type);
        hashMap.put(this.basicItemData.SMALLIMAGE, this.smallImage);
        hashMap.put(this.basicItemData.MEDIUMIMAGE, this.mediumImage);
        hashMap.put(this.basicItemData.LARGEIMAGE, this.largeImage);
        Calendar calendar = Calendar.getInstance();
        String time = JR.toString(JR.boxLong(calendar.getTimeInMillis()));
        hashMap.put(EntryData.getInstance().LASTMODIFIED, time);
        hashMap.put(this.basicItemData.PRICE, JR.toString(this.price));
        hashMap.put(this.basicItemData.COMMENT, this.comment);
        hashMap.put(this.basicItemData.CUSTOMS, this.customs);
        hashMap.put(this.basicItemData.DOWNLOADS, this.getDownloads());
        hashMap.put(this.basicItemData.GROUPS, this.groups);
        hashMap.put(this.basicItemData.OPTIONS, this.options);
        hashMap.put(this.basicItemData.PERMISSIONS, this.permissions);
        hashMap.put(this.basicItemData.SPECIALS, this.specials);
        return hashMap;
        }
    

        public virtual BasicArrayList toVector()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().PRODUCTSEARCHLOGGING))
        {
            this.logUtil.putF(this.commonStrings.START, this, "toVector");
        }
        BasicArrayList values = new BasicArrayListD();
        values.add(this.itemId);
        values.add(this.number);
        values.add(this.inBaskets);
        values.add(this.weight);
        values.add(this.enabled);
        values.add(this.newOrUsed);
        values.add(this.summary);
        values.add(this.distributor);
        values.add(this.idUsedByDistributor);
        values.add(this.producedBy);
        values.add(this.productionDate);
        values.add(this.startProductionDate);
        values.add(this.description);
        values.add(this.keywords);
        values.add(this.category);
        values.add(this.type);
        values.add(this.getSmallImage());
        values.add(this.getMediumImage());
        values.add(this.getLargeImage());
        Calendar calendar = Calendar.getInstance();
        String time = JR.toString(JR.boxLong(calendar.getTimeInMillis()));
        values.add(time);
        values.add(time);
        values.add(JR.toString(this.price));
        values.add(this.comment);
        values.add(this.customs);
        values.add(this.getDownloads());
        values.add(this.groups);
        values.add(this.options);
        values.add(this.permissions);
        values.add(this.specials);
        return values;
        }
    

        public virtual Object getKey()
        {
        return ((Object)(this.getId()));
        }
    }
}

