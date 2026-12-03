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

    public class NameSpaceRequestParam
    {
        public LogUtil logUtil;
        public BasicArrayList nameSpaceVector;
        public HashMap nameSpacePropertiesHashMap;
        public String value;

        public void jfields_NameSpaceRequestParam()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(String nameSpace, String value)
        {
            this.jfields_NameSpaceRequestParam();
        this.nameSpaceVector = new BasicArrayListD();
        this.nameSpacePropertiesHashMap = StdUtil.getInstance().createHashMap();
        this.value = value;
        int32 beginIndex = JString.indexOf(nameSpace, NameSpaceRequestParamData.NAME);
        if (beginIndex < 0)
        {
            { JR.Throw(new JException("Not a NameSpaceRequest")); return; }
        }
        String packages = JString.substring(nameSpace, (beginIndex + JString.length(NameSpaceRequestParamData.NAME)) + JString.length(NameSpaceRequestParamData.SEP));
        Tokenizer sepTokenizer = new Tokenizer(NameSpaceRequestParamData.SEP);
        BasicArrayList nameSpaceWithPropertiesVector = sepTokenizer.getTokensFromString(packages, new BasicArrayListD());
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF(JR.cat("\nSep Tokens: ", JR.str(JR.toString(nameSpaceWithPropertiesVector))), this, "NameSpaceRequestParam()");
        }
        Tokenizer nameSpaceAndPropertiesTokenizer = new Tokenizer(NameSpaceRequestParamData.PROPERTIES);
        int32 packageIndex = 0;
        BasicArrayList list = new BasicArrayListD();
        int32 index = 0;
        int32 size = nameSpaceWithPropertiesVector.size();
        while (index < size)
        {
            String nameSpaceWithProperties = ((String)(Object)(nameSpaceWithPropertiesVector.get(index++)));
            list.clear();
            BasicArrayList nameSpaceAndPropertiesVector = nameSpaceAndPropertiesTokenizer.getTokensFromString(nameSpaceWithProperties, list);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
            {
                this.logUtil.putF(JR.cat("\nPackageName and PackageName Properties Tokens: ", JR.str(JR.toString(nameSpaceAndPropertiesVector))), this, "NameSpaceRequestParam()");
            }
            if (nameSpaceAndPropertiesVector.size() > 0)
            {
                String packageName = ((String)(Object)(nameSpaceAndPropertiesVector.get(0)));
                if (packageName == null)
                {
                    { JR.Throw(new JException("Package Name Is Null")); return; }
                }
                this.nameSpaceVector.add(packageName);
                if (nameSpaceAndPropertiesVector.size() > 1)
                {
                    String properties = ((String)(Object)(nameSpaceAndPropertiesVector.get(1)));
                    HashMap packagePropertiesHashMap = this.generatePackagePropertiesHashMap(properties);
                    this.nameSpacePropertiesHashMap.put(JInteger.toString(packageIndex), packagePropertiesHashMap);
                }
                packageIndex++;
            }
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF(JR.cat("NameSpace: ", JR.str(JR.toString(this.nameSpaceVector))), this, "NameSpaceRequestParam()");
        }
        }
    

        public virtual BasicArrayList getPackages()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF(JR.cat("NameSpace: ", JR.str(JR.toString(this.nameSpaceVector))), this, "getPackages()");
        }
        return this.nameSpaceVector;
        }
    

        public virtual HashMap getPackageProperties(int32 packageIndex)
        {
        HashMap packagePropertiesHashMap = ((HashMap)(Object)(this.nameSpacePropertiesHashMap.get(JInteger.toString(packageIndex))));
        if (packagePropertiesHashMap == null)
        {
            packagePropertiesHashMap = StdUtil.getInstance().createHashMap();
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF(JR.cat("Package Properties: ", JR.str(JR.toString(packagePropertiesHashMap))), this, "getPackagesProperties()");
        }
        return packagePropertiesHashMap;
        }
    

        public virtual String getValue()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
        {
            this.logUtil.putF(JR.cat("\nValue: ", JR.str(this.value)), this, "getValue()");
        }
        return this.value;
        }
    

        public HashMap generatePackagePropertiesHashMap(String properties)
        {
        Tokenizer propertiesTokenizer = new Tokenizer(NameSpaceRequestParamData.PROPERTIESSEPARATOR);
        HashMap packagePropertiesHashMap = StdUtil.getInstance().createHashMap();
        BasicArrayList propertyVector = propertiesTokenizer.getTokensFromString(properties, new BasicArrayListD());
        BasicArrayList list = new BasicArrayListD();
        Tokenizer propertyTokenizer = new Tokenizer(HtmlNameMathData.getInstance().EQUALS);
        int32 index = 0;
        int32 size = propertyVector.size();
        while (index < size)
        {
            String property = ((String)(Object)(propertyVector.get(index)));
            list.clear();
            BasicArrayList propertyNameValueVector = propertyTokenizer.getTokensFromString(property, list);
            int32 index2 = 0;
            while (index2 < propertyNameValueVector.size())
            {
                String propertyName = ((String)(Object)(propertyNameValueVector.get(index2++)));
                if (propertyNameValueVector.size() > 1)
                {
                    String propertyValue = ((String)(Object)(propertyNameValueVector.get(index2++)));
                    if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().HTTPREQUEST))
                    {
                        this.logUtil.putF(JR.cat(JR.cat(JR.cat("\nProperty Name: ", JR.str(propertyName)), "\nProperty Value: "), JR.str(propertyValue)), this, "generatePackagePropertiesHashMap()");
                    }
                    packagePropertiesHashMap.put(propertyName, propertyValue);
                }
                else
                {
                    packagePropertiesHashMap.put(propertyName, StringUtil.getInstance().EMPTY_STRING);
                }
            }
        }
        return packagePropertiesHashMap;
        }
    }
}

