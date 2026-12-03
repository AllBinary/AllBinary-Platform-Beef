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

    public class DateRangeOrderHistoryView : HttpStoreComponentView, ValidationComponentInterface, DomNodeInterface
    {
        public LogUtil logUtil;
        public String VIEWALLORDERS;
        public String VIEWORDERSINLASTHOUR;
        public String VIEWORDERSINLASTDAY;
        public String VIEWORDERSINLASTWEEK;
        public String VIEWORDERSINLAST30DAYS;
        public HttpServletRequest request;
        public String shipped;
        public String partiallyShipped;
        public String processing;
        public String preprocessing;
        public String cancelled;
        public String dateType;
        public String toDate;
        public String fromDate;
        public String fromYear;
        public String fromMonth;
        public String fromDay;
        public String fromHour;
        public String toYear;
        public String toMonth;
        public String toDay;
        public String toHour;
        public String command;
        public String ON;
        public int32 MAXLEN;

        public void jfields_DateRangeOrderHistoryView()
        {
            this.logUtil = LogUtil.getInstance();
            this.VIEWALLORDERS = "View All";
            this.VIEWORDERSINLASTHOUR = "Last Hour";
            this.VIEWORDERSINLASTDAY = "Last Day";
            this.VIEWORDERSINLASTWEEK = "Last Week";
            this.VIEWORDERSINLAST30DAYS = "30 Days";
            this.ON = "on";
            this.MAXLEN = 15;
        }
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
            this.jfields_DateRangeOrderHistoryView();
        
        this.request = ((HttpServletRequest)(Object)(this.getPageContext().getRequest()));
        this.getFormData();
        }
    

        public void getFormData()
        {
        this.dateType = this.request.getParameter(OrderHistoryData.DATETYPE);
        this.preprocessing = this.request.getParameter(OrderHistoryData.PREPROCESSINGNAME);
        this.shipped = this.request.getParameter(OrderHistoryData.SHIPPEDNAME);
        this.partiallyShipped = this.request.getParameter(OrderHistoryData.PARTIALLYSHIPPEDNAME);
        this.processing = this.request.getParameter(OrderHistoryData.PROCESSINGNAME);
        this.cancelled = this.request.getParameter(OrderHistoryData.CANCELLEDNAME);
        this.fromYear = this.request.getParameter(OrderHistoryData.FROMYEAR);
        this.fromMonth = this.request.getParameter(OrderHistoryData.FROMMONTH);
        this.fromDay = this.request.getParameter(OrderHistoryData.FROMDAY);
        this.fromHour = this.request.getParameter(OrderHistoryData.FROMHOUR);
        this.toYear = this.request.getParameter(OrderHistoryData.TOYEAR);
        this.toMonth = this.request.getParameter(OrderHistoryData.TOMONTH);
        this.toDay = this.request.getParameter(OrderHistoryData.TODAY);
        this.toHour = this.request.getParameter(OrderHistoryData.TOHOUR);
        this.command = this.request.getParameter(GLOBALS2.ADMINCOMMAND);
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
    

        public virtual Node toXmlNode(Document document)
        {
        {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Attempt to View orders in (fromDate=");
                stringBuffer.append_(this.fromDate);
                stringBuffer.append_(",toDate=");
                stringBuffer.append_(this.toDate);
                stringBuffer.append_(") and status");
                this.logUtil.putF(JR.toString(stringBuffer), this, "view");
            }
            Node node = document.createElement(OrderData.ORDERS);
            if ((this.preprocessing != null) && (JString.compareTo(this.preprocessing, this.ON) == 0))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("Adding Preprocessing Orders", this, "toXmlNode");
                }
                BasicArrayList orderHistoryVector = OrderHistoryEntityFactory.getInstance().getOrders(OrderHistoryData.PREPROCESSING, this.fromDate, this.toDate);
                int32 size = orderHistoryVector.size();
                for (int32 index = 0; index < size; index++)
                {
                    OrderHistory orderHistory = ((OrderHistory)(Object)(orderHistoryVector.get(index)));
                    node.appendChild(orderHistory.toXmlNode(document));
                }
            }
            if ((this.shipped != null) && (JString.compareTo(this.shipped, this.ON) == 0))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("Adding Shipped Orders", this, "toXmlNode");
                }
                BasicArrayList orderHistoryVector = OrderHistoryEntityFactory.getInstance().getOrders(OrderHistoryData.SHIPPED, this.fromDate, this.toDate);
                int32 size = orderHistoryVector.size();
                for (int32 index = 0; index < size; index++)
                {
                    OrderHistory orderHistory = ((OrderHistory)(Object)(orderHistoryVector.get(index)));
                    node.appendChild(orderHistory.toXmlNode(document));
                }
            }
            if ((this.partiallyShipped != null) && (JString.compareTo(this.partiallyShipped, this.ON) == 0))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("Adding Partially Shipped Orders", this, "toDomNode");
                }
                BasicArrayList orderHistoryVector = OrderHistoryEntityFactory.getInstance().getOrders(OrderHistoryData.PARTIALLYSHIPPED, this.fromDate, this.toDate);
                int32 size = orderHistoryVector.size();
                for (int32 index = 0; index < size; index++)
                {
                    OrderHistory orderHistory = ((OrderHistory)(Object)(orderHistoryVector.get(index)));
                    node.appendChild(orderHistory.toXmlNode(document));
                }
            }
            if ((this.processing != null) && (JString.compareTo(this.processing, this.ON) == 0))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("Adding Processing Orders", this, "toXmlNode");
                }
                BasicArrayList orderHistoryVector = OrderHistoryEntityFactory.getInstance().getOrders(OrderHistoryData.PROCESSING, this.fromDate, this.toDate);
                int32 size = orderHistoryVector.size();
                for (int32 index = 0; index < size; index++)
                {
                    OrderHistory orderHistory = ((OrderHistory)(Object)(orderHistoryVector.get(index)));
                    node.appendChild(orderHistory.toXmlNode(document));
                }
            }
            if ((this.cancelled != null) && (JString.compareTo(this.cancelled, this.ON) == 0))
            {
                if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
                {
                    this.logUtil.putF("Adding Cancelled Orders", this, "view");
                }
                BasicArrayList orderHistoryVector = OrderHistoryEntityFactory.getInstance().getOrders(OrderHistoryData.CANCELLED, this.fromDate, this.toDate);
                int32 size = orderHistoryVector.size();
                for (int32 index = 0; index < size; index++)
                {
                    OrderHistory orderHistory = ((OrderHistory)(Object)(orderHistoryVector.get(index)));
                    node.appendChild(orderHistory.toXmlNode(document));
                }
            }
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PREPROCESSINGNAME, OrderHistoryData.PREPROCESSING));
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PROCESSINGNAME, OrderHistoryData.PROCESSING));
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.CANCELLEDNAME, OrderHistoryData.CANCELLED));
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.PARTIALLYSHIPPEDNAME, OrderHistoryData.PARTIALLYSHIPPED));
            node.appendChild(ModDomHelper.createNameValueNodes(document, OrderHistoryData.SHIPPEDNAME, OrderHistoryData.SHIPPED));
            node.appendChild(ModDomHelper.createNameValueNodes(document, GLOBALS2.VIEWNAME, GLOBALS2.VIEW));
            return node;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().XSLLOGGINGERROR))
            {
                this.logUtil.put(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            return null;
        }
        }
    

        public virtual Object isValid()
        {
        {
            Object isValid = true;
            if ((this.dateType == null) || ((JString.compareTo(this.dateType, OrderHistoryData.TYPELONG) != 0) && (JString.compareTo(this.dateType, OrderHistoryData.TYPECAESAR) != 0)))
            {
                isValid = false;
            }
            if (this.dateType != null)
            {
                if (JString.compareTo(this.dateType, OrderHistoryData.TYPELONG) == 0)
                {
                    Calendar calendar = Calendar.getInstance();
                    int64 currentTime = calendar.getTimeInMillis();
                    String rangeDate = StringUtil.getInstance().EMPTY_STRING;
                    if (JString.compareTo(this.command, this.VIEWORDERSINLASTHOUR) == 0)
                    {
                        int64 oneHour = ((((int64)(60))) * 60) * 1000;
                        rangeDate = JR.toString(JR.boxLong(oneHour));
                    }
                    else if (JString.compareTo(this.command, this.VIEWORDERSINLASTDAY) == 0)
                    {
                        int64 oneDay = (((((int64)(24))) * 60) * 60) * 1000;
                        rangeDate = JR.toString(JR.boxLong(oneDay));
                    }
                    else if (JString.compareTo(this.command, this.VIEWORDERSINLASTWEEK) == 0)
                    {
                        int64 oneWeek = ((((((int64)(7))) * 24) * 60) * 60) * 1000;
                        rangeDate = JR.toString(JR.boxLong(oneWeek));
                    }
                    else if (JString.compareTo(this.command, this.VIEWORDERSINLAST30DAYS) == 0)
                    {
                        int64 thirtyDays = ((((((int64)(30))) * 24) * 60) * 60) * 1000;
                        rangeDate = JR.toString(JR.boxLong(thirtyDays));
                    }
                    else if (JString.compareTo(this.command, this.VIEWALLORDERS) == 0)
                    {
                        rangeDate = JR.toString(JR.boxLong(currentTime));
                    }
                    int64 rangeDateLong = JR.longValue(JR.boxLong(rangeDate));
                    this.fromDate = JR.toString(JR.boxLong(currentTime - rangeDateLong));
                    String time = JString.newString(JR.toString(JR.boxLong(currentTime)));
                    this.toDate = time;
                }
                else if (JString.compareTo(this.dateType, OrderHistoryData.TYPECAESAR) == 0)
                {
                    Calendar calendar = Calendar.getInstance();
                    TimeUtil.getInstance().setCalendar(calendar, this.fromYear, this.fromMonth, this.fromDay, this.fromHour);
                    this.fromDate = JR.toString(JR.boxLong(calendar.getTimeInMillis()));
                    TimeUtil.getInstance().setCalendar(calendar, this.toYear, this.toMonth, this.toDay, this.toHour);
                    this.toDate = JR.toString(JR.boxLong(calendar.getTimeInMillis()));
                }
                if (StringValidationUtil.getInstance().isEmpty(this.toDate) || (JString.length(this.toDate) > this.MAXLEN))
                {
                    isValid = false;
                }
                if (StringValidationUtil.getInstance().isEmpty(this.fromDate) || (JString.length(this.fromDate) > this.MAXLEN))
                {
                    isValid = false;
                }
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                StringMaker stringBuffer = new StringMaker();
                stringBuffer.append_("Attempt to View orders in (fromDate=");
                stringBuffer.append_(this.fromDate);
                stringBuffer.append_(",toDate=");
                stringBuffer.append_(this.toDate);
                stringBuffer.append_(")");
                this.logUtil.putF(JR.toString(stringBuffer), this, this.commonStrings.IS_VALID);
            }
            return isValid;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.put("Exception in validation", this, this.commonStrings.IS_VALID, e);
            }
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
            StringMaker result = new StringMaker();
            if ((this.dateType == null) || ((JString.compareTo(this.dateType, OrderHistoryData.TYPELONG) != 0) && (JString.compareTo(this.dateType, OrderHistoryData.TYPECAESAR) != 0)))
            {
                result.append_("DATETYPE not recognized");
            }
            if (StringValidationUtil.getInstance().isEmpty(this.toDate) || (JString.length(this.toDate) > this.MAXLEN))
            {
                result.append_("Invalid To Date");
            }
            if (StringValidationUtil.getInstance().isEmpty(this.fromDate) || (JString.length(this.fromDate) > this.MAXLEN))
            {
                result.append_("Invalid From Date");
            }
            return JR.toString(result);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Getting Validation Info";
        }
        }
    

        public override TransformInfoInterface getTransformInfoInterface()
        {
        return base.getTransformInfoInterface();
        }
    }
}

