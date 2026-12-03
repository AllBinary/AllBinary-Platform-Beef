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

    public class BasicWorkFlow
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public Document workFlowDoc;
        public String workFlowName;
        public String storeName;

        public void jfields_BasicWorkFlow()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_BasicWorkFlow();
        this.workFlowName = StringUtil.getInstance().EMPTY_STRING;
        this.workFlowDoc = DomDocumentHelper.create();
        Node workFlowNode = this.workFlowDoc.createElement(WorkFlowData.getInstance().WORKFLOW);
        this.workFlowDoc.appendChild(workFlowNode);
        }
    

        public this(HashMap hashMap, PageContext pageContext)
        {
            this.jfields_BasicWorkFlow();
        WeblisketSession weblisketSession = new WeblisketSession(hashMap, pageContext);
        this.storeName = weblisketSession.getStoreName();
        HashMap requestHashMap = new RequestParams(pageContext).toHashMap();
        this.workFlowName = ((String)(Object)(requestHashMap.get(WorkFlowData.getInstance().NAME)));
        this.workFlowDoc = DomDocumentHelper.create(((String)(Object)(requestHashMap.get(WorkFlowData.getInstance().DATA))));
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_BasicWorkFlow();
        this.workFlowName = ((String)(Object)(hashMap.get(WorkFlowData.getInstance().NAME)));
        this.storeName = ((String)(Object)(hashMap.get(StoreFrontData.getInstance().NAME)));
        this.workFlowDoc = DomDocumentHelper.create(((String)(Object)(hashMap.get(WorkFlowData.getInstance().DATA))));
        }
    

        public virtual String getName()
        {
        return this.workFlowName;
        }
    

        public virtual String getStoreName()
        {
        return this.storeName;
        }
    

        public virtual Object getKey()
        {
        return ((Object)(this.getName()));
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList values = new BasicArrayListD();
        values.add(this.workFlowName);
        values.add(this.storeName);
        values.add(XmlDocumentHelper.toString(this.workFlowDoc));
        Calendar calendar = Calendar.getInstance();
        String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
        values.add(time);
        values.add(time);
        return values;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(WorkFlowData.getInstance().NAME, this.workFlowName);
        hashMap.put(StoreFrontData.getInstance().NAME, this.storeName);
        hashMap.put(WorkFlowData.getInstance().DATA, XmlDocumentHelper.toString(this.workFlowDoc));
        Calendar calendar = Calendar.getInstance();
        String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
        hashMap.put(EntryData.getInstance().LASTMODIFIED, time);
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            HashMap hashMap = this.toHashMap();
            Set keySet = hashMap.keySet();
            Node node = document.createElement(WorkFlowData.getInstance().WORKFLOW);
            Object[] nameArray = keySet.toArray();
            int32 size = ((int32)nameArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                String name = ((String)(Object)(nameArray[index]));
                String value = ((String)(Object)(hashMap.get(name)));
                node.appendChild(ModDomHelper.createNameValueNodes(document, name, value));
            }
            return node;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlNode()", e);
            }
            return null;
        }
        }
    

        public virtual Document toXmlDoc()
        {
        {
            return this.workFlowDoc;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlDoc()", e);
            }
            return null;
        }
        }
    

        public virtual Object isValid()
        {
        {
            Object returnBoolean = true;
            if (this.workFlowName == null)
            {
                returnBoolean = false;
            }
            return returnBoolean;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put("Failed to validate", this, this.commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual String validationInfo()
        {
        {
            StringMaker stringBuffer = new StringMaker();
            if (this.workFlowName == null)
            {
                stringBuffer.append_("No WorkFlow name specified.");
            }
            return JR.toString(stringBuffer);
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
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    }
}

