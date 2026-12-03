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

    public class RequestParams
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public Map map;
        public String KEY;
        public String VALUE;

        public void jfields_RequestParams()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.KEY = "Key: ";
            this.VALUE = " Value: ";
        }
    

        public this()
        {
            this.jfields_RequestParams();
        this.logUtil.putF("New RequestParams Size: 0", this, this.commonStrings.CONSTRUCTOR);
        }
    

        public this(HttpServletRequest request)
        {
            this.jfields_RequestParams();
        this.map = request.getParameterMap();
        this.logUtil.putF(JR.cat("RequestParams Size: ", JR.str(this.getMap().keySet().size())), this, this.commonStrings.CONSTRUCTOR);
        }
    

        public this(PageContext pageContext)
        {
            this.jfields_RequestParams();
        this.map = pageContext.getRequest().getParameterMap();
        this.logUtil.putF(JR.cat("Request Params Size: ", JR.str(this.getMap().keySet().size())), this, this.commonStrings.CONSTRUCTOR);
        }
    

        public virtual void setMap(Map map)
        {
        this.map = map;
        }
    

        public virtual Map getMap()
        {
        return this.map;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        {
            Node node = document.createElement(RequestData.REQUEST);
            StringMaker stringBuffer = new StringMaker();
            Set keys = this.map.keySet();
            Object[] keyArray = keys.toArray();
            int32 size = ((int32)keyArray.Count);
            for (int32 i = 0; i < size; i++)
            {
                String key = ((String)(Object)(keyArray[i]));
                String[] values = ((String[])(Object)(this.map.get(key)));
                stringBuffer.delete_(0, stringBuffer.length());
                stringBuffer.append_(this.KEY);
                stringBuffer.append_(key);
                stringBuffer.append_(this.VALUE);
                stringBuffer.append_(values[0]);
                this.logUtil.putF(JR.toString(stringBuffer), this, "toXmlNode(document)");
                node.appendChild(ModDomHelper.createNameValueNodes(document, RequestData.PARAMETER, JString.newString(key), JString.newString(values[0])));
            }
            return node;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, "toXmlNode(document)", e);
            return null;
        }
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        Set keys = this.map.keySet();
        Object[] keyArray = keys.toArray();
        int32 size = ((int32)keyArray.Count);
        StringMaker stringBuffer = new StringMaker();
        for (int32 i = 0; i < size; i++)
        {
            String key = ((String)(Object)(keyArray[i]));
            String[] values = ((String[])(Object)(this.map.get(key)));
            hashMap.put(JString.newString(key), JString.newString(values[0]));
        }
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_("RequestParams: ");
        stringBuffer.append_(JR.toString(this.map));
        stringBuffer.append_("\ntoHashMap: ");
        stringBuffer.append_(JR.toString(hashMap));
        this.logUtil.putF(JR.toString(stringBuffer), this, "toHashMap()");
        return hashMap;
        }
    }
}

