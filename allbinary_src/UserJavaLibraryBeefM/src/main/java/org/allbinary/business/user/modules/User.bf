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

    public class User : UserInterface
    {
        public LogUtil logUtil;
        public String userName;
        public String prefixName;
        public String firstName;
        public String lastName;
        public String middleName;
        public String suffixName;
        public String company;
        public String positionAtCompany;
        public String mainEmail;
        public String secondaryEmail;
        public String homePhone;
        public String cellPhone;
        public String workPhone;
        public String otherContact;
        public String electronicDevice;
        public String fax;
        public UserRole role;
        public String encryption;
        public String secret;
        public Password password;
        public String enable;
        public String permissions;
        public UserConfigurationInterface userConfigurationInterface;

        public void jfields_User()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_User();
        this.userConfigurationInterface = UserConfigurationInterfaceFactory.getInstance();
        this.password = new Password(StringUtil.getInstance().EMPTY_STRING);
        }
    

        public this(HttpServletRequest request)
        {
            this.jfields_User();
        this.getFormData(new RequestParams(request).toHashMap());
        this.userConfigurationInterface = UserConfigurationInterfaceFactory.getInstance(this.getRole());
        }
    

        public this(HashMap userHashMap)
        {
            this.jfields_User();
        this.getFormData(userHashMap);
        this.userConfigurationInterface = UserConfigurationInterfaceFactory.getInstance(this.getRole());
        }
    

        public virtual void getFormData(HashMap userHashMap)
        {
        this.userName = new UserName(userHashMap).get();
        StringUtil stringUtil = StringUtil.getInstance();
        String passwordString = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.PASSWORD))));
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (stringValidationUtil.isEmpty(this.userName) && stringValidationUtil.isEmpty(passwordString))
        {
            this.userName = stringUtil.getNonNull(((String)(Object)(userHashMap.get(WeblisketSessionData.REMOVABLEUSERNAME))));
            passwordString = stringUtil.getNonNull(((String)(Object)(userHashMap.get(WeblisketSessionData.REMOVABLEPASSWORD))));
        }
        String encryption = stringUtil.getNonNull(((String)(Object)(userHashMap.get(EntryData.getInstance().ENCRYPTION))));
        String secret = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.SECRET))));
        this.password = new Password(passwordString);
        this.prefixName = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.PREFIXNAME))));
        this.firstName = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.FIRSTNAME))));
        this.lastName = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.LASTNAME))));
        this.middleName = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.MIDDLENAME))));
        this.suffixName = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.SUFFIXNAME))));
        this.company = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.COMPANY))));
        this.positionAtCompany = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.POSITIONATCOMPANY))));
        this.mainEmail = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.MAINEMAIL))));
        this.secondaryEmail = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.SECONDARYEMAIL))));
        this.homePhone = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.HOMEPHONE))));
        this.cellPhone = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.CELLPHONE))));
        this.workPhone = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.WORKPHONE))));
        this.otherContact = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.OTHERCONTACT))));
        this.electronicDevice = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.ELECTRONICDEVICE))));
        this.fax = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.FAX))));
        this.role = UserRoleB.getRole(((String)(Object)(userHashMap.get(JString.toString(UserRoleData.NAME)))));
        this.permissions = stringUtil.getNonNull(((String)(Object)(userHashMap.get(UserData.PERMISSIONS))));
        if ((!(stringValidationUtil.isEmpty(this.permissions))) && (JString.compareTo(this.permissions, StoreFrontData.getInstance().NAME) == 0))
        {
            this.permissions = stringUtil.getNonNull(((String)(Object)(userHashMap.get(StoreFrontData.getInstance().NAME))));
        }
        else if (this.permissions == null)
        {
            this.permissions = "No Permissions";
        }
        this.enable = stringUtil.getNonNull(((String)(Object)(userHashMap.get(EntryData.getInstance().ENABLE))));
        }
    

        public virtual Object isValid()
        {
        {
            Object valid = true;
            if (!(UserName.getInstance().isValid(this.userName).booleanValue()))
            {
                valid = false;
            }
            if (!(this.password.isValid().booleanValue()))
            {
                valid = false;
            }
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            if (!(stringValidationUtil.isValidRequired(this.firstName, 1, UserData.MAXLEN)))
            {
                valid = false;
            }
            if (!(stringValidationUtil.isValidRequired(this.lastName, 1, UserData.MAXLEN)))
            {
                valid = false;
            }
            if ((!(stringValidationUtil.isValidRequired(this.mainEmail, 1, UserData.MAXLEN))) || (JString.indexOf(this.mainEmail, "@") == (-1)))
            {
                valid = false;
            }
            return valid;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VALIDATIONERROR))
            {
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put("Failed to validate form", this, commonStrings.IS_VALID, e);
            }
            return false;
        }
        }
    

        public virtual String validationInfo()
        {
        {
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(UserName.getValidationInfo(this.userName));
            stringBuffer.append_(this.password.getValidationInfo());
            if (!(stringValidationUtil.isValidRequired(this.firstName, 1, UserData.MAXLEN)))
            {
                stringBuffer.append_("Please enter a valid First Name.<br />");
            }
            if (!(stringValidationUtil.isValidRequired(this.lastName, 1, UserData.MAXLEN)))
            {
                stringBuffer.append_("Please enter a valid Last Name.<br />");
            }
            if ((!(stringValidationUtil.isValidRequired(this.mainEmail, 1, UserData.MAXLEN))) || (JString.indexOf(this.mainEmail, "@") == (-1)))
            {
                stringBuffer.append_("Please enter a valid email address.<br />");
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
    

        public virtual void setUserName(String value)
        {
        this.userName = value;
        }
    

        public virtual void setPrefixName(String value)
        {
        this.prefixName = value;
        }
    

        public virtual void setFirstName(String value)
        {
        this.firstName = value;
        }
    

        public virtual void setLastName(String value)
        {
        this.lastName = value;
        }
    

        public virtual void setMiddleName(String value)
        {
        this.middleName = value;
        }
    

        public virtual void setSuffixName(String value)
        {
        this.suffixName = value;
        }
    

        public virtual void setCompany(String value)
        {
        this.company = value;
        }
    

        public virtual void setPositionAtCompany(String value)
        {
        this.positionAtCompany = value;
        }
    

        public virtual void setMainEmail(String value)
        {
        this.mainEmail = value;
        }
    

        public virtual void setSecondaryEmail(String value)
        {
        this.secondaryEmail = value;
        }
    

        public virtual void setHomePhone(String value)
        {
        this.homePhone = value;
        }
    

        public virtual void setCellPhone(String value)
        {
        this.cellPhone = value;
        }
    

        public virtual void setWorkPhone(String value)
        {
        this.workPhone = value;
        }
    

        public virtual void setOtherContact(String value)
        {
        this.otherContact = value;
        }
    

        public virtual void setElectronicContact(String value)
        {
        this.electronicDevice = value;
        }
    

        public virtual void setFax(String value)
        {
        this.fax = value;
        }
    

        public virtual void setRole(UserRole role)
        {
        this.role = role;
        }
    

        public virtual void setPermissions(String value)
        {
        this.permissions = value;
        }
    

        public virtual void setEncryption(String value)
        {
        this.encryption = value;
        }
    

        public virtual void setSecret(String value)
        {
        this.secret = value;
        }
    

        public virtual void setPassword(String value)
        {
        this.password.set(value);
        }
    

        public virtual void enable()
        {
        this.setEnable("Yes");
        }
    

        public virtual void disable()
        {
        this.setEnable("No");
        }
    

        public virtual void setEnable(String enable)
        {
        this.enable = enable;
        }
    

        public virtual String getUserName()
        {
        return this.userName;
        }
    

        public virtual String getPrefixName()
        {
        return this.prefixName;
        }
    

        public virtual String getFirstName()
        {
        return this.firstName;
        }
    

        public virtual String getLastName()
        {
        return this.lastName;
        }
    

        public virtual String getMiddleName()
        {
        return this.middleName;
        }
    

        public virtual String getSuffixName()
        {
        return this.suffixName;
        }
    

        public virtual String getCompany()
        {
        return this.company;
        }
    

        public virtual String getPositionAtCompany()
        {
        return this.positionAtCompany;
        }
    

        public virtual String getMainEmail()
        {
        return this.mainEmail;
        }
    

        public virtual String getSecondaryEmail()
        {
        return this.secondaryEmail;
        }
    

        public virtual String getHomePhone()
        {
        return this.homePhone;
        }
    

        public virtual String getCellPhone()
        {
        return this.cellPhone;
        }
    

        public virtual String getWorkPhone()
        {
        return this.workPhone;
        }
    

        public virtual String getOtherContact()
        {
        return this.otherContact;
        }
    

        public virtual String getElectronicContact()
        {
        return this.electronicDevice;
        }
    

        public virtual String getFax()
        {
        return this.fax;
        }
    

        public virtual UserRole getRole()
        {
        return this.role;
        }
    

        public virtual String getPermissions()
        {
        return this.permissions;
        }
    

        public virtual String getEncryption()
        {
        return this.encryption;
        }
    

        public virtual String getSecret()
        {
        return this.secret;
        }
    

        public virtual String getPassword()
        {
        return this.password.get();
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList values = new BasicArrayListD();
        values.add(this.userName);
        values.add(this.prefixName);
        values.add(this.firstName);
        values.add(this.lastName);
        values.add(this.middleName);
        values.add(this.suffixName);
        values.add(this.company);
        values.add(this.positionAtCompany);
        values.add(this.mainEmail);
        values.add(this.secondaryEmail);
        values.add(this.homePhone);
        values.add(this.cellPhone);
        values.add(this.workPhone);
        values.add(this.otherContact);
        values.add(this.electronicDevice);
        values.add(this.fax);
        values.add(JR.toString(this.getRole()));
        UserConfigurationDomDocumentMapping userConfigurationDomDocumentMapping = new UserConfigurationDomDocumentMapping(this.getUserConfigurationInterface());
        values.add(userConfigurationDomDocumentMapping.toDomDocumentString());
        values.add(this.permissions);
        values.addAllList(this.password.toVector(this.secret));
        values.add(this.enable);
        Calendar calendar = Calendar.getInstance();
        String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
        values.add(time);
        values.add(time);
        return values;
        }
    

        public virtual HashMap toHashMap()
        {
        HashMap values = StdUtil.getInstance().createHashMap();
        values.put(UserData.USERNAME, this.userName);
        values.put(UserData.PREFIXNAME, this.prefixName);
        values.put(UserData.FIRSTNAME, this.firstName);
        values.put(UserData.LASTNAME, this.lastName);
        values.put(UserData.MIDDLENAME, this.middleName);
        values.put(UserData.SUFFIXNAME, this.suffixName);
        values.put(UserData.COMPANY, this.company);
        values.put(UserData.POSITIONATCOMPANY, this.positionAtCompany);
        values.put(UserData.MAINEMAIL, this.mainEmail);
        values.put(UserData.SECONDARYEMAIL, this.secondaryEmail);
        values.put(UserData.HOMEPHONE, this.homePhone);
        values.put(UserData.CELLPHONE, this.cellPhone);
        values.put(UserData.WORKPHONE, this.workPhone);
        values.put(UserData.OTHERCONTACT, this.otherContact);
        values.put(UserData.ELECTRONICDEVICE, this.electronicDevice);
        values.put(UserData.FAX, this.fax);
        if (this.getRole() != null)
        {
            values.put(JString.toString(UserRoleData.NAME), JR.toString(this.getRole()));
        }
        UserConfigurationDomDocumentMapping userConfigurationDomDocumentMapping = new UserConfigurationDomDocumentMapping(this.getUserConfigurationInterface());
        values.put(UserData.CONFIGURATION, userConfigurationDomDocumentMapping.toDomDocumentString());
        values.put(UserData.PERMISSIONS, this.permissions);
        values.putAll(this.password.toHashMap(this.secret));
        values.put(EntryData.getInstance().ENABLE, this.enable);
        Calendar calendar = Calendar.getInstance();
        String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
        values.put(EntryData.getInstance().LASTMODIFIED, time);
        return values;
        }
    

        public virtual HashMap toPasswordHashMap()
        {
        return this.password.toHashMap(this.secret);
        }
    

        public virtual void validateSession(WeblisketSessionInterface weblisketSession)
        {
        weblisketSession.setAuthenticated();
        weblisketSession.setRole(this.getRole());
        weblisketSession.setUserName(this.getUserName());
        }
    

        public virtual void updateSession(WeblisketSessionInterface weblisketSession)
        {
        }
    

        public virtual Object isSessionValid()
        {
        return true;
        }
    

        public virtual Object getKey()
        {
        return ((Object)(this.userName));
        }
    

        public virtual Document toValidationInfoDoc()
        {
        return null;
        }
    

        public virtual Node toValidationInfoNode(Document document)
        {
        return null;
        }
    

        public virtual UserConfigurationInterface getUserConfigurationInterface()
        {
        return this.userConfigurationInterface;
        }
    

        public virtual void setUserConfigurationInterface(UserConfigurationInterface userConfigurationInterface)
        {
        this.userConfigurationInterface = userConfigurationInterface;
        }
    }
}

