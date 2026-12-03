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

    public class StreetAddress
    {
        public LogUtil logUtil;
        public String id;
        public String name;
        public String street;
        public String city;
        public String state;
        public String code;
        public String country;
        public bool isDefault;

        public void jfields_StreetAddress()
        {
            this.logUtil = LogUtil.getInstance();
            this.isDefault = false;
        }
    

        public this()
        {
            this.jfields_StreetAddress();
        }
    

        public this(Node node)
        {
            this.jfields_StreetAddress();
        Node nameNode = DomSearchHelper.getNode(StreetAddressData.NAME, node.getChildNodes());
        this.name = DomNodeHelper.getTextNodeValue(nameNode);
        Node streetNode = DomSearchHelper.getNode(StreetAddressData.STREET, node.getChildNodes());
        this.street = DomNodeHelper.getTextNodeValue(streetNode);
        Node cityNode = DomSearchHelper.getNode(StreetAddressData.CITY, node.getChildNodes());
        this.city = DomNodeHelper.getTextNodeValue(cityNode);
        Node stateNode = DomSearchHelper.getNode(StreetAddressData.STATE, node.getChildNodes());
        this.state = DomNodeHelper.getTextNodeValue(stateNode);
        Node codeNode = DomSearchHelper.getNode(StreetAddressData.CODE, node.getChildNodes());
        this.code = DomNodeHelper.getTextNodeValue(codeNode);
        Node countryNode = DomSearchHelper.getNode(StreetAddressData.COUNTRY, node.getChildNodes());
        this.country = DomNodeHelper.getTextNodeValue(countryNode);
        this.log();
        }
    

        public this(StreetAddress streetAddress)
        {
            this.jfields_StreetAddress();
        this.id = streetAddress.getId();
        this.name = streetAddress.getName();
        this.street = streetAddress.getStreet();
        this.city = streetAddress.getCity();
        this.state = streetAddress.getState();
        this.code = streetAddress.getCode();
        this.country = streetAddress.getCountry();
        this.isDefault = streetAddress.isDefault();
        this.log();
        }
    

        public this(HttpServletRequest request)
        {
            this.jfields_StreetAddress();
        this.setId(request.getParameter(StreetAddressData.ID));
        this.setName(request.getParameter(StreetAddressData.NAME));
        this.setStreet(request.getParameter(StreetAddressData.STREET));
        this.setCity(request.getParameter(StreetAddressData.CITY));
        this.setState(request.getParameter(StreetAddressData.STATE));
        this.setCode(request.getParameter(StreetAddressData.CODE));
        this.setCountry(request.getParameter(StreetAddressData.COUNTRY));
        this.log();
        }
    

        public this(String name, String street, String city, String state, String code, String country)
        {
            this.jfields_StreetAddress();
        this.name = name;
        this.street = street;
        this.city = city;
        this.state = state;
        this.code = code;
        this.country = country;
        this.log();
        }
    

        public this(HashMap address)
        {
            this.jfields_StreetAddress();
        this.id = ((String)(Object)(address.get(StreetAddressData.ID)));
        this.name = ((String)(Object)(address.get(StreetAddressData.NAME)));
        this.street = ((String)(Object)(address.get(StreetAddressData.STREET)));
        this.city = ((String)(Object)(address.get(StreetAddressData.CITY)));
        this.state = ((String)(Object)(address.get(StreetAddressData.STATE)));
        this.code = ((String)(Object)(address.get(StreetAddressData.CODE)));
        this.country = ((String)(Object)(address.get(StreetAddressData.COUNTRY)));
        String def = ((String)(Object)(address.get(StreetAddressData.DEFAULT)));
        if ((def != null) && (JString.compareTo(def, StreetAddressData.DEFAULT) == 0))
        {
            this.isDefault = true;
        }
        else
        {
            this.isDefault = false;
        }
        this.log();
        }
    

        public void log()
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGING))
        {
            this.logUtil.putF(JR.cat("Created Address: \n", JR.str(this.toHashMap())), this, "log");
        }
        }
    

        public virtual void setId(String id)
        {
        this.id = id;
        }
    

        public virtual void setName(String name)
        {
        this.name = name;
        }
    

        public virtual void setStreet(String value)
        {
        this.street = value;
        }
    

        public virtual void setCity(String value)
        {
        this.city = value;
        }
    

        public virtual void setState(String value)
        {
        this.state = value;
        }
    

        public virtual void setCode(String value)
        {
        this.code = value;
        }
    

        public virtual void setCountry(String value)
        {
        this.country = value;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getStreet()
        {
        return this.street;
        }
    

        public virtual String getCity()
        {
        return this.city;
        }
    

        public virtual String getState()
        {
        return this.state;
        }
    

        public virtual String getCode()
        {
        return this.code;
        }
    

        public virtual String getCountry()
        {
        return this.country;
        }
    

        public virtual String getId()
        {
        return this.id;
        }
    

        public virtual bool isDefault()
        {
        return this.isDefault;
        }
    

        public virtual Object isEmpty()
        {
        String EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
        if ((((((((((((this.getName() == null) && (JString.compareTo(this.getName(), EMPTY_STRING) == 0)) && (this.getStreet() == null)) && (JString.compareTo(this.getStreet(), EMPTY_STRING) == 0)) && (this.getCity() == null)) && (JString.compareTo(this.getCity(), EMPTY_STRING) == 0)) && (this.getState() == null)) && (JString.compareTo(this.getState(), EMPTY_STRING) == 0)) && (this.getCode() == null)) && (JString.compareTo(this.getCode(), EMPTY_STRING) == 0)) && (this.getCountry() == null)) && (JString.compareTo(this.getCountry(), EMPTY_STRING) == 0))
        {
            return true;
        }
        return false;
        }
    

        public virtual Object isValid()
        {
        String EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
        if ((((((((((((this.getName() == null) || (JString.compareTo(this.getName(), EMPTY_STRING) == 0)) || (this.getStreet() == null)) || (JString.compareTo(this.getStreet(), EMPTY_STRING) == 0)) || (this.getCity() == null)) || (JString.compareTo(this.getCity(), EMPTY_STRING) == 0)) || (this.getState() == null)) || (JString.compareTo(this.getState(), EMPTY_STRING) == 0)) || (this.getCode() == null)) || (JString.compareTo(this.getCode(), EMPTY_STRING) == 0)) || (this.getCountry() == null)) || (JString.compareTo(this.getCountry(), EMPTY_STRING) == 0))
        {
            return false;
        }
        return true;
        }
    

        public virtual String validationInfo()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("Address Failed To Validate - All fields must contain data.<br></br>");
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (!(stringValidationUtil.isValidRequired(this.getName(), StreetAddressData.MIN, StreetAddressData.MAX)))
        {
            stringBuffer.append_("Please enter a valid name");
            stringBuffer.append_("<br></br>");
        }
        if (!(stringValidationUtil.isValidRequired(this.getStreet(), StreetAddressData.MIN, StreetAddressData.MAX)))
        {
            stringBuffer.append_("Please enter a valid street");
            stringBuffer.append_("<br></br>");
        }
        if (!(stringValidationUtil.isValidRequired(this.getCity(), StreetAddressData.MIN, StreetAddressData.MAX)))
        {
            stringBuffer.append_("Please enter a valid city");
            stringBuffer.append_("<br></br>");
        }
        if (!(stringValidationUtil.isValidRequired(this.getState(), StreetAddressData.MIN, StreetAddressData.MAX)))
        {
            stringBuffer.append_("Please enter a valid state");
            stringBuffer.append_("<br></br>");
        }
        if (!(stringValidationUtil.isValidRequired(this.getCode(), StreetAddressData.MIN, StreetAddressData.MAX)))
        {
            stringBuffer.append_("Please enter a valid zipcode");
            stringBuffer.append_("<br></br>");
        }
        if (!(stringValidationUtil.isValidRequired(this.getCountry(), StreetAddressData.MIN, StreetAddressData.MAX)))
        {
            stringBuffer.append_("Please enter a valid country");
            stringBuffer.append_("<br></br>");
        }
        return JR.toString(stringBuffer);
        }
    

        public Document toValidationInfoDoc()
        {
        return null;
        }
    

        public Node toValidationInfoNode(Document document)
        {
        {
            Node node = document.createElement(StreetAddressData.FORM);
            node.appendChild(this.toXmlNode(document));
            return node;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLLOGGINGERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, "toValidationInfoNode", e);
            }
            return null;
        }
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(StreetAddressData.ID, this.id);
        hashMap.put(StreetAddressData.NAME, this.name);
        hashMap.put(StreetAddressData.STREET, this.street);
        hashMap.put(StreetAddressData.CITY, this.city);
        hashMap.put(StreetAddressData.STATE, this.state);
        hashMap.put(StreetAddressData.CODE, this.code);
        hashMap.put(StreetAddressData.COUNTRY, this.country);
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        StringUtil stringUtil = StringUtil.getInstance();
        HashMap hashMap = this.toHashMap();
        Set keySet = hashMap.keySet();
        Object[] keyArray = keySet.toArray();
        int32 size = ((int32)keyArray.Count);
        Node node = document.createElement(StreetAddressData.ADDRESS);
        for (int32 i = 0; i < size; i++)
        {
            String name = ((String)(Object)(keyArray[i]));
            String value = stringUtil.getNonNull(((String)(Object)(hashMap.get(name))));
            node.appendChild(ModDomHelper.createNameValueNodes(document, name, value));
        }
        return node;
        }
    }
}

