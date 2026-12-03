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

    public class QuoteRequest
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String id;
        public String userName;
        public String projectInfo;
        public String userComments;
        public String budget;
        public String timeFrame;
        public String comments;

        public void jfields_QuoteRequest()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(String userName, HttpServletRequest request)
        {
            this.jfields_QuoteRequest();
        QuoteRequestData quoteRequestData = QuoteRequestData.getInstance();
        this.id = new QuoteRequestIdGenerator().getNext();
        this.setUserName(userName);
        this.setProjectInfo(((String)(Object)(request.getParameter(quoteRequestData.PROJECT_INFO))));
        this.setUserComments(((String)(Object)(request.getParameter(quoteRequestData.CUSTOMER_COMMENTS))));
        this.setBudget(((String)(Object)(request.getParameter(quoteRequestData.BUDGET))));
        this.setTimeFrame(((String)(Object)(request.getParameter(quoteRequestData.TIMEFRAME))));
        this.setComments(((String)(Object)(request.getParameter(quoteRequestData.COMMENTS))));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
        {
            this.logUtil.putF(JR.cat("Created with: ", JR.str(this.toHashMap())), this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_QuoteRequest();
        QuoteRequestData quoteRequestData = QuoteRequestData.getInstance();
        this.id = ((String)(Object)(hashMap.get(quoteRequestData.ID)));
        this.setUserName(((String)(Object)(hashMap.get(UserData.USERNAME))));
        this.setProjectInfo(((String)(Object)(hashMap.get(quoteRequestData.PROJECT_INFO))));
        this.setUserComments(((String)(Object)(hashMap.get(quoteRequestData.CUSTOMER_COMMENTS))));
        this.setBudget(((String)(Object)(hashMap.get(quoteRequestData.BUDGET))));
        this.setTimeFrame(((String)(Object)(hashMap.get(quoteRequestData.TIMEFRAME))));
        this.setComments(((String)(Object)(hashMap.get(quoteRequestData.COMMENTS))));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPER))
        {
            this.logUtil.putF(JR.cat("Created with: ", JR.str(this.toHashMap())), this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public virtual Object isValid()
        {
        {
            Object valid = true;
            if (((this.userName == null) || (JString.length(this.userName) < 4)) || (JString.length(this.userName) > 250))
            {
                valid = false;
            }
            if (((this.projectInfo == null) || (JString.length(this.projectInfo) < 0)) || (JString.length(this.projectInfo) > AbSqlData.MAXBLOB))
            {
                valid = false;
            }
            if (((this.userComments == null) || (JString.length(this.userComments) < 0)) || (JString.length(this.userComments) > AbSqlData.MAXBLOB))
            {
                valid = false;
            }
            if (((this.budget == null) || (JString.length(this.budget) < 0)) || (JString.length(this.budget) > AbSqlData.MAXBLOB))
            {
                valid = false;
            }
            if (((this.timeFrame == null) || (JString.length(this.timeFrame) < 0)) || (JString.length(this.timeFrame) > AbSqlData.MAXBLOB))
            {
                valid = false;
            }
            if (((this.comments == null) || (JString.length(this.comments) < 0)) || (JString.length(this.comments) > AbSqlData.MAXBLOB))
            {
                valid = false;
            }
            return valid;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put("Failed to validate form", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            if (((this.userName == null) || (JString.length(this.userName) < 4)) || (JString.length(this.userName) > 250))
            {
                stringBuffer.append_("Please enter a User Name with more than 4 characters.<br>");
            }
            if (((this.projectInfo == null) || (JString.length(this.projectInfo) < 0)) || (JString.length(this.projectInfo) > AbSqlData.MAXBLOB))
            {
                stringBuffer.append_(JR.cat(JR.cat("Please enter Project Info with less than ", JR.str(AbSqlData.MAXBLOB)), " characters.<br>"));
            }
            if (((this.userComments == null) || (JString.length(this.userComments) < 0)) || (JString.length(this.userComments) > AbSqlData.MAXBLOB))
            {
                stringBuffer.append_(JR.cat(JR.cat("Please enter User Comments with less than ", JR.str(AbSqlData.MAXBLOB)), " characters.<br>"));
            }
            if (((this.budget == null) || (JString.length(this.budget) < 0)) || (JString.length(this.budget) > AbSqlData.MAXBLOB))
            {
                stringBuffer.append_(JR.cat(JR.cat("Please enter Budget with less than ", JR.str(AbSqlData.MAXBLOB)), " characters.<br>"));
            }
            if (((this.timeFrame == null) || (JString.length(this.timeFrame) < 0)) || (JString.length(this.timeFrame) > AbSqlData.MAXBLOB))
            {
                stringBuffer.append_(JR.cat(JR.cat("Please enter time frame with less than ", JR.str(AbSqlData.MAXBLOB)), " characters.<br>"));
            }
            if (((this.comments == null) || (JString.length(this.comments) < 0)) || (JString.length(this.comments) > AbSqlData.MAXBLOB))
            {
                stringBuffer.append_(JR.cat(JR.cat("Please enter comments with less than ", JR.str(AbSqlData.MAXBLOB)), " characters.<br>"));
            }
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
        }
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList values = new BasicArrayListD();
        values.add(this.id);
        values.add(this.userName);
        values.add(this.projectInfo);
        values.add(this.userComments);
        values.add(this.budget);
        values.add(this.timeFrame);
        values.add(this.comments);
        Calendar calendar = Calendar.getInstance();
        String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
        values.add(time);
        values.add(time);
        return values;
        }
    

        public virtual HashMap toHashMap()
        {
        QuoteRequestData quoteRequestData = QuoteRequestData.getInstance();
        HashMap values = StdUtil.getInstance().createHashMap();
        values.put(UserData.USERNAME, this.userName);
        values.put(quoteRequestData.PROJECT_INFO, this.projectInfo);
        values.put(quoteRequestData.CUSTOMER_COMMENTS, this.userComments);
        values.put(quoteRequestData.BUDGET, this.budget);
        values.put(quoteRequestData.TIMEFRAME, this.timeFrame);
        values.put(quoteRequestData.COMMENTS, this.comments);
        Calendar calendar = Calendar.getInstance();
        String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
        values.put(EntryData.getInstance().LASTMODIFIED, time);
        return values;
        }
    

        public virtual void setUserName(String value)
        {
        this.userName = value;
        }
    

        public virtual void setProjectInfo(String value)
        {
        this.projectInfo = value;
        }
    

        public virtual void setUserComments(String value)
        {
        this.userComments = value;
        }
    

        public virtual void setBudget(String value)
        {
        this.budget = value;
        }
    

        public virtual void setTimeFrame(String value)
        {
        this.timeFrame = value;
        }
    

        public virtual void setComments(String value)
        {
        this.comments = value;
        StringUtil stringUtil = StringUtil.getInstance();
        if (this.comments == null)
        {
            this.comments = stringUtil.EMPTY_STRING;
        }
        }
    

        public virtual String getUserName()
        {
        return this.userName;
        }
    

        public virtual String getProjectInfo()
        {
        return this.projectInfo;
        }
    

        public virtual String getUserComments()
        {
        return this.userComments;
        }
    

        public virtual String getBudget()
        {
        return this.budget;
        }
    

        public virtual String getTimeFrame()
        {
        return this.timeFrame;
        }
    

        public virtual String getComments()
        {
        return this.comments;
        }
    }
}

