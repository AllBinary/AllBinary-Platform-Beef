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

    public class StoreFront : StoreFrontInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public Directory directory;
        public StringUtil stringUtil;
        public AbPathUtil abPathUtil;
        public String name;
        public String basketName;
        public String homeHostName;
        public AbPath homeHostNamePath;
        public String hostName;
        public AbPath hostNamePath;
        public String testHomeHostName;
        public AbPath testHomeHostNamePath;
        public String testHostName;
        public AbPath testHostNamePath;
        public AbPath imagePath;
        public AbPath staticPath;
        public AbPath categoryPath;
        public String inventoryControl;
        public ContextConfigurationInterface contextConfigurationInterface;
        public String subStores;
        public String tagLocation;
        public String packageLocation;
        public String ftp;
        public AbPath ftpPath;
        public String ftpUserName;
        public String ftpPassword;
        public String testFtp;
        public AbPath testFtpPath;
        public String testFtpUserName;
        public String testFtpPassword;
        public String timeCreated;
        public String lastModified;
        public int32 MINCHAR;
        public int32 MINSTORENAMELENGTH;
        public int32 MAXCHAR;
        public String EMPTY_STRING;
        public String[] ONE_EMPTY_STRING_ARRAY;
        public static String RESOURCES;

        static this()
        {
            StoreFront.RESOURCES = JR.cat(" Resources", JR.str(AbPathData.getInstance().SEPARATOR));
        }

        public void jfields_StoreFront()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.directory = Directory.getInstance();
            this.stringUtil = StringUtil.getInstance();
            this.abPathUtil = AbPathUtil.getInstance();
            this.name = this.stringUtil.EMPTY_STRING;
            this.basketName = this.stringUtil.EMPTY_STRING;
            this.homeHostName = this.stringUtil.EMPTY_STRING;
            this.homeHostNamePath = this.abPathUtil.NO_ABPATH;
            this.hostName = this.stringUtil.EMPTY_STRING;
            this.hostNamePath = this.abPathUtil.NO_ABPATH;
            this.testHomeHostName = this.stringUtil.EMPTY_STRING;
            this.testHomeHostNamePath = this.abPathUtil.NO_ABPATH;
            this.testHostName = this.stringUtil.EMPTY_STRING;
            this.testHostNamePath = this.abPathUtil.NO_ABPATH;
            this.imagePath = this.abPathUtil.NO_ABPATH;
            this.staticPath = this.abPathUtil.NO_ABPATH;
            this.categoryPath = this.abPathUtil.NO_ABPATH;
            this.inventoryControl = this.stringUtil.EMPTY_STRING;
            this.subStores = this.stringUtil.EMPTY_STRING;
            this.tagLocation = this.stringUtil.EMPTY_STRING;
            this.packageLocation = this.stringUtil.EMPTY_STRING;
            this.ftp = this.stringUtil.EMPTY_STRING;
            this.ftpPath = this.abPathUtil.NO_ABPATH;
            this.ftpUserName = this.stringUtil.EMPTY_STRING;
            this.ftpPassword = this.stringUtil.EMPTY_STRING;
            this.testFtp = this.stringUtil.EMPTY_STRING;
            this.testFtpPath = this.abPathUtil.NO_ABPATH;
            this.testFtpUserName = this.stringUtil.EMPTY_STRING;
            this.testFtpPassword = this.stringUtil.EMPTY_STRING;
            this.timeCreated = this.stringUtil.EMPTY_STRING;
            this.lastModified = this.stringUtil.EMPTY_STRING;
            this.MINCHAR = 0;
            this.MINSTORENAMELENGTH = 1;
            this.MAXCHAR = 255;
            this.EMPTY_STRING = StringUtil.getInstance().EMPTY_STRING;
            this.ONE_EMPTY_STRING_ARRAY = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY;
        }
    

        public this()
        {
            this.jfields_StoreFront();
        this.contextConfigurationInterface = new ContextConfiguration();
        }
    

        public this(HttpServletRequest request)
        {
            this.jfields_StoreFront();
        this.getFormData(new RequestParams(request).toHashMap());
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().EMAILLOGGING))
        {
            this.logUtil.putF("TWB- needs update for adding and updating context configuration - currently defaults to admin context config", this, "StoreFront");
        }
        this.setContextConfigurationInterface(ContextConfigurationInterfaceFactory.getInstance().getInstance("Admin"));
        }
    

        public this(HashMap hashMap)
        {
            this.jfields_StoreFront();
        this.getFormData(hashMap);
        String domDocumentString = ((String)(Object)(hashMap.get(StoreFrontData.getInstance().CONFIGURATION)));
        if (domDocumentString == null)
        {
            Document document = DomDocumentHelper.create(domDocumentString);
            this.setContextConfigurationInterface(ContextConfigurationInterfaceFactory.getInstance().getInstance(document));
        }
        }
    

        public bool isColumn(String columnName)
        {
        if ((JString.compareTo(columnName, StoreFrontData.getInstance().NAME) == 0) || (JString.compareTo(columnName, UserData.MAINEMAIL) == 0))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public AbPath createPath(String key, HashMap hashMap)
        {
        return new AbPath(this.create(this.EMPTY_STRING, key, hashMap), StringUtil.getInstance().EMPTY_STRING);
        }
    

        public AbPath createPath(String append_, String key, HashMap hashMap)
        {
        return new AbPath(this.create(append_, key, hashMap), StringUtil.getInstance().EMPTY_STRING);
        }
    

        public String get(String key, HashMap hashMap)
        {
        return this.create(this.EMPTY_STRING, key, hashMap);
        }
    

        public String create(String append_, String key, HashMap hashMap)
        {
        String path = ((String)(Object)(hashMap.get(key)));
        if (StringValidationUtil.getInstance().isEmpty(path))
        {
            return this.EMPTY_STRING;
        }
        else
        {
            if (this.isColumn(path))
            {
                return JR.cat(JR.str(((String)(Object)(hashMap.get(path)))), JR.str(append_));
            }
            else
            {
                return path;
            }
        }
        }
    

        public void getFormData(HashMap storeHashMap)
        {
        StoreFrontData storeFrontData = StoreFrontData.getInstance();
        this.name = ((String)(Object)(storeHashMap.get(storeFrontData.NAME)));
        this.basketName = ((String)(Object)(storeHashMap.get(storeFrontData.NAME)));
        this.homeHostName = ((String)(Object)(storeHashMap.get(storeFrontData.HOMEHOSTNAME)));
        this.homeHostNamePath = this.createPath(storeFrontData.HOMEHOSTNAMEPATH, storeHashMap);
        this.hostName = ((String)(Object)(storeHashMap.get(storeFrontData.HOSTNAME)));
        this.hostNamePath = this.createPath(storeFrontData.HOSTNAMEPATH, storeHashMap);
        this.testHomeHostName = ((String)(Object)(storeHashMap.get(storeFrontData.TESTHOMEHOSTNAME)));
        this.testHomeHostNamePath = this.createPath(storeFrontData.TESTHOMEHOSTNAMEPATH, storeHashMap);
        this.testHostName = ((String)(Object)(storeHashMap.get(storeFrontData.TESTHOSTNAME)));
        this.testHostNamePath = this.createPath(storeFrontData.TESTHOSTNAMEPATH, storeHashMap);
        this.imagePath = this.createPath(StoreFront.RESOURCES, storeFrontData.IMAGEPATH, storeHashMap);
        this.staticPath = this.createPath(JR.cat(" Products", JR.str(AbPathData.getInstance().SEPARATOR)), storeFrontData.STATICPATH, storeHashMap);
        this.categoryPath = this.createPath(StoreFront.RESOURCES, storeFrontData.CATEGORYPATH, storeHashMap);
        this.inventoryControl = ((String)(Object)(storeHashMap.get(storeFrontData.INVENTORYCONTROL)));
        this.subStores = ((String)(Object)(storeHashMap.get(storeFrontData.SUBSTORES)));
        this.tagLocation = ((String)(Object)(storeHashMap.get(storeFrontData.TAGLOCATION)));
        this.packageLocation = ((String)(Object)(storeHashMap.get(storeFrontData.PACKAGELOCATION)));
        this.ftp = ((String)(Object)(storeHashMap.get(storeFrontData.FTP)));
        this.ftpPath = this.createPath(storeFrontData.FTPPATH, storeHashMap);
        this.ftpUserName = ((String)(Object)(storeHashMap.get(storeFrontData.FTPUSERNAME)));
        this.ftpPassword = ((String)(Object)(storeHashMap.get(storeFrontData.FTPPASSWORD)));
        this.testFtp = ((String)(Object)(storeHashMap.get(storeFrontData.TESTFTP)));
        this.testFtpPath = this.createPath(storeFrontData.TESTFTPPATH, storeHashMap);
        this.testFtpUserName = ((String)(Object)(storeHashMap.get(storeFrontData.TESTFTPUSERNAME)));
        this.testFtpPassword = ((String)(Object)(storeHashMap.get(storeFrontData.TESTFTPPASSWORD)));
        this.timeCreated = ((String)(Object)(storeHashMap.get(EntryData.getInstance().TIMECREATED)));
        this.lastModified = ((String)(Object)(storeHashMap.get(EntryData.getInstance().LASTMODIFIED)));
        }
    

        public virtual Object isNameValid()
        {
        if (!(StringValidationUtil.getInstance().isValidRequired(this.name, this.MINSTORENAMELENGTH, this.MAXCHAR)))
        {
            return false;
        }
        else
        {
            bool isEscapedCharactersContained = false;
            String storeNameEscaped = StringEscapeUtils.escapeHtml3(this.name);
            if (JString.compareTo(this.name, storeNameEscaped) != 0)
            {
                isEscapedCharactersContained = true;
            }
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            bool isSpacesContained = false;
            if (stringValidationUtil.containsSpaces(this.name))
            {
                isSpacesContained = true;
            }
            if (isSpacesContained || isEscapedCharactersContained)
            {
                HashMap hashMap = SpecialCharacterUtil.getHashMap();
                hashMap.put(new String[] (CommonSeps.getInstance().SPACE), this.ONE_EMPTY_STRING_ARRAY);
                this.name = new Replace(hashMap).all(this.name);
            }
        }
        return true;
        }
    

        public virtual Object isValid()
        {
        Object valid = true;
        valid = this.isNameValid();
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (!(stringValidationUtil.isValidRequired(this.basketName, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidRequired(this.homeHostName, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(JR.toString(this.homeHostNamePath), this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidRequired(this.hostName, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidRequired(JR.toString(this.hostNamePath), this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.testHomeHostName, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(JR.toString(this.testHomeHostNamePath), this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.testHostName, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(JR.toString(this.testHostNamePath), this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidRequired(JR.toString(this.imagePath), this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidRequired(JR.toString(this.staticPath), this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidRequired(JR.toString(this.categoryPath), this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidRequired(this.inventoryControl, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.subStores, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.tagLocation, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidRequired(this.packageLocation, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.ftp, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(JR.toString(this.ftpPath), this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.ftpUserName, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.ftpPassword, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.testFtp, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(JR.toString(this.testFtpPath), this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.testFtpUserName, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (!(stringValidationUtil.isValidNotRequired(this.testFtpPassword, this.MINCHAR, this.MAXCHAR)))
        {
            valid = false;
        }
        if (JR.booleanValue(valid) == true)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual String nameValidationInfo()
        {
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (!(stringValidationUtil.isValidRequired(this.name, this.MINCHAR, this.MAXCHAR)))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("Name is invalid. Must be < ");
            stringBuffer.appendint(this.MAXCHAR);
            stringBuffer.append_(" and > 0 characters.<br>");
            return JR.toString(stringBuffer);
        }
        return this.EMPTY_STRING;
        }
    

        public virtual String validationInfo()
        {
        {
            StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(this.nameValidationInfo());
            if (!(stringValidationUtil.isValidRequired(this.basketName, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_("Basket name is invalid. Must be < ");
                stringBuffer.appendint(this.MAXCHAR);
                stringBuffer.append_(" and > 0 characters.<br>");
            }
            if (!(stringValidationUtil.isValidRequired(this.homeHostName, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_("Home host name is invalid. Must be < ");
                stringBuffer.appendint(this.MAXCHAR);
                stringBuffer.append_(" and > 0 characters.<br>");
            }
            if (!(stringValidationUtil.isValidNotRequired(JR.toString(this.homeHostNamePath), this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_("Home host name path is invalid. Must be < ");
                stringBuffer.appendint(this.MAXCHAR);
                stringBuffer.append_(" and > 0 characters.<br>");
            }
            if (!(stringValidationUtil.isValidRequired(this.hostName, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_("Host name is invalid. Must be < ");
                stringBuffer.appendint(this.MAXCHAR);
                stringBuffer.append_(" and > 0 characters.<br>");
            }
            if (!(stringValidationUtil.isValidRequired(JR.toString(this.hostNamePath), this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_("Host name path is invalid. Must be < ");
                stringBuffer.appendint(this.MAXCHAR);
                stringBuffer.append_(" and > 0 characters.<br>");
            }
            if (!(stringValidationUtil.isValidNotRequired(this.testHomeHostName, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Test home host name is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidNotRequired(JR.toString(this.testHomeHostNamePath), this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Test home host name path is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidNotRequired(this.testHostName, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Test host name is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidNotRequired(JR.toString(this.testHostNamePath), this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Test host name path is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidRequired(JR.toString(this.imagePath), this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Image path is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidRequired(JR.toString(this.staticPath), this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Static path is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidRequired(JR.toString(this.categoryPath), this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Category path is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidRequired(this.inventoryControl, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Inventory control is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidNotRequired(this.subStores, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Sub stores is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidNotRequired(this.tagLocation, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Tag location is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidRequired(this.packageLocation, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Package location is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidNotRequired(this.ftp, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Ftp is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidNotRequired(JR.toString(this.ftpPath), this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Ftp path is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidNotRequired(this.ftpUserName, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Ftp username is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidNotRequired(this.ftpPassword, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Ftp password is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidNotRequired(this.testFtp, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Test ftp is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidNotRequired(JR.toString(this.testFtpPath), this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Test ftp Path is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidNotRequired(this.testFtpUserName, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Test ftp username is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
            }
            if (!(stringValidationUtil.isValidNotRequired(this.testFtpPassword, this.MINCHAR, this.MAXCHAR)))
            {
                stringBuffer.append_(JR.cat(JR.cat("Test ftp password is invalid. Must be < ", JR.str(this.MAXCHAR)), " and > 0 characters.<br>"));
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
    

        public virtual String getTestHtmlPath()
        {
        return JR.cat(JR.str(URLGLOBALS.getTestHtmlPath()), JR.str(this.getCurrentHostNamePath()));
        }
    

        public virtual String getCurrentHostName()
        {
        String location = this.EMPTY_STRING;
        if (URLGLOBALS.isTestingMode())
        {
            location = this.getTestHostName();
        }
        else
        {
            location = this.getHostName();
        }
        return location;
        }
    

        public virtual String getCurrentHostNamePath()
        {
        String location = this.EMPTY_STRING;
        if (URLGLOBALS.isTestingMode())
        {
            location = this.getTestHostNamePath();
        }
        else
        {
            location = this.getHostNamePath();
        }
        return location;
        }
    

        public virtual String getCurrentHomeHostName()
        {
        String location = this.EMPTY_STRING;
        if (URLGLOBALS.isTestingMode())
        {
            location = this.getTestHomeHostName();
        }
        else
        {
            location = this.getHomeHostName();
        }
        return location;
        }
    

        public virtual String getCurrentHomeHostNamePath()
        {
        String location = this.EMPTY_STRING;
        if (URLGLOBALS.isTestingMode())
        {
            location = this.getTestHomeHostNamePath();
        }
        else
        {
            location = this.getHomeHostNamePath();
        }
        return location;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual String getBasketName()
        {
        return this.basketName;
        }
    

        public virtual String getHomeHostName()
        {
        return this.homeHostName;
        }
    

        public virtual String getHomeHostNamePath()
        {
        return JR.toString(this.homeHostNamePath);
        }
    

        public virtual String getHostName()
        {
        return this.hostName;
        }
    

        public virtual String getHostNamePath()
        {
        return JR.toString(this.hostNamePath);
        }
    

        public virtual String getTestHomeHostName()
        {
        return this.testHomeHostName;
        }
    

        public virtual String getTestHomeHostNamePath()
        {
        return JR.toString(this.testHomeHostNamePath);
        }
    

        public virtual String getTestHostName()
        {
        return this.testHostName;
        }
    

        public virtual String getTestHostNamePath()
        {
        return JR.toString(this.testHostNamePath);
        }
    

        public virtual String getStaticPath()
        {
        return JR.toString(this.staticPath);
        }
    

        public virtual String getCategoryPath()
        {
        return JR.toString(this.categoryPath);
        }
    

        public virtual String getInventoryControl()
        {
        return this.inventoryControl;
        }
    

        public virtual BasicArrayList getSubStores()
        {
        {
            Tokenizer tokenizer = new Tokenizer(CommonSeps.getInstance().SEMICOLON);
            BasicArrayList subStoreVector = tokenizer.getTokensFromString(this.subStores, new BasicArrayListD());
            return subStoreVector;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return default; }
        }
        }
    

        public virtual String getTagLocation()
        {
        return this.tagLocation;
        }
    

        public virtual String getPackageLocation()
        {
        return this.packageLocation;
        }
    

        public virtual String getFtp()
        {
        return this.ftp;
        }
    

        public virtual String getFtpUserName()
        {
        return this.ftpUserName;
        }
    

        public virtual String getFtpPassword()
        {
        return this.ftpPassword;
        }
    

        public virtual String getTestFtp()
        {
        return this.testFtp;
        }
    

        public virtual String getTestFtpUserName()
        {
        return this.testFtpUserName;
        }
    

        public virtual String getTestFtpPassword()
        {
        return this.testFtpPassword;
        }
    

        public virtual String getFtpPath()
        {
        return JR.toString(this.ftpPath);
        }
    

        public virtual String getTestFtpPath()
        {
        return JR.toString(this.testFtpPath);
        }
    

        public virtual String getTimeCreated()
        {
        return this.timeCreated;
        }
    

        public virtual String getLastModified()
        {
        return this.lastModified;
        }
    

        public virtual void setName(String value)
        {
        this.name = value;
        }
    

        public virtual void setBasketName(String value)
        {
        this.basketName = value;
        }
    

        public virtual void setHomeHostName(String value)
        {
        this.homeHostName = value;
        }
    

        public virtual void setHomeHostNamePath(String value)
        {
        this.homeHostNamePath = new AbPath(value, StringUtil.getInstance().EMPTY_STRING);
        }
    

        public virtual void setHostName(String value)
        {
        this.hostName = value;
        }
    

        public virtual void setHostNamePath(String value)
        {
        this.hostNamePath = new AbPath(value, StringUtil.getInstance().EMPTY_STRING);
        }
    

        public virtual void setTestHomeHostName(String value)
        {
        this.testHomeHostName = value;
        }
    

        public virtual void setTestHomeHostNamePath(String value)
        {
        this.testHomeHostNamePath = new AbPath(value, StringUtil.getInstance().EMPTY_STRING);
        }
    

        public virtual void setTestHostName(String value)
        {
        this.testHostName = value;
        }
    

        public virtual void setTestHostNamePath(String value)
        {
        this.testHostNamePath = new AbPath(value, StringUtil.getInstance().EMPTY_STRING);
        }
    

        public virtual void setImagePath(String value)
        {
        this.imagePath = new AbPath(value, StringUtil.getInstance().EMPTY_STRING);
        }
    

        public virtual void setStaticPath(String value)
        {
        this.staticPath = new AbPath(value, StringUtil.getInstance().EMPTY_STRING);
        }
    

        public virtual void setCategoryPath(String value)
        {
        this.categoryPath = new AbPath(value, StringUtil.getInstance().EMPTY_STRING);
        }
    

        public virtual void setSubStores(String value)
        {
        this.subStores = value;
        }
    

        public virtual void setTagLocation(String value)
        {
        this.tagLocation = value;
        }
    

        public virtual void setPackageLocation(String value)
        {
        this.packageLocation = value;
        }
    

        public virtual void setInventoryControl(String value)
        {
        this.inventoryControl = value;
        }
    

        public virtual void getPackageLocation(String value)
        {
        this.packageLocation = value;
        }
    

        public virtual void setFtp(String value)
        {
        this.ftp = value;
        }
    

        public virtual void setFtpUserName(String value)
        {
        this.ftpUserName = value;
        }
    

        public virtual void setFtpPassword(String value)
        {
        this.ftpPassword = value;
        }
    

        public virtual void setTestFtp(String value)
        {
        this.testFtp = value;
        }
    

        public virtual void setTestFtpUserName(String value)
        {
        this.testFtpUserName = value;
        }
    

        public virtual void setTestFtpPassword(String value)
        {
        this.testFtpPassword = value;
        }
    

        public virtual void setTimeCreated(String value)
        {
        this.timeCreated = value;
        }
    

        public virtual void setLastModified(String value)
        {
        this.lastModified = value;
        }
    

        public virtual void setFtpPath(String value)
        {
        this.ftpPath = new AbPath(value, StringUtil.getInstance().EMPTY_STRING);
        }
    

        public virtual void setTestFtpPath(String value)
        {
        this.testFtpPath = new AbPath(value, StringUtil.getInstance().EMPTY_STRING);
        }
    

        public bool createDirectories()
        {
        AbPath storeAbPath = new AbPath(JR.cat(JR.str(URLGLOBALS.getWebappPath()), JR.str(this.getCurrentHomeHostNamePath())), StringUtil.getInstance().EMPTY_STRING);
        if (!(this.directory.create(storeAbPath)))
        {
            return false;
        }
        if (!(this.directory.create(new AbPath(JR.cat(JR.str(storeAbPath), JR.str(this.getCategoryPath())), StringUtil.getInstance().EMPTY_STRING))))
        {
            return false;
        }
        if (!(this.directory.create(new AbPath(JR.cat(JR.str(storeAbPath), JR.str(this.getStaticPath())), StringUtil.getInstance().EMPTY_STRING))))
        {
            return false;
        }
        return true;
        }
    

        public virtual void install(int32 current, int32 total)
        {
        {
            if (!(this.createDirectories()))
            {
                { JR.Throw(new JException("Unable to create store directories")); return; }
            }
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_(URLGLOBALS.getMainPath());
            stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH);
            String viewPath = JR.toString(stringBuffer);
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_(viewPath);
            stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().INSTALLPATH);
            AbPath fromDirectoryAbPath = new AbPath(JR.toString(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_(viewPath);
            stringBuffer.append_("special");
            stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
            AbPath fromSpecialDirectoryAbPath = new AbPath(JR.toString(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
            stringBuffer.delete_(0, stringBuffer.length());
            stringBuffer.append_(viewPath);
            stringBuffer.append_(this.getName());
            stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
            AbPath toDirectoryAbPath = new AbPath(JR.toString(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
            if (current == 0)
            {
                if (!(this.directory.create(toDirectoryAbPath)))
                {
                    { JR.Throw(new JException(JR.cat("Unable to create store view directory: ", JR.str(JR.toString(toDirectoryAbPath))))); return; }
                }
            }
            int32 viewTotal = (total * 85) / 100;
            int32 installTotal = (total * 93) / 100;
            if (current < viewTotal)
            {
                AbFile file = AbFile.createAbFileFromAbPath(fromSpecialDirectoryAbPath);
                if (file.isDirectory())
                {
                    int32 halfViewTotal = viewTotal / 2;
                    if (current < halfViewTotal)
                    {
                        this.installViews(fromSpecialDirectoryAbPath, toDirectoryAbPath, current, halfViewTotal);
                    }
                    else if (current < viewTotal)
                    {
                        this.installViews(fromDirectoryAbPath, toDirectoryAbPath, current - halfViewTotal, viewTotal - halfViewTotal);
                    }
                }
                else
                {
                    this.installViews(fromDirectoryAbPath, toDirectoryAbPath, current, viewTotal);
                }
            }
            else if (current < installTotal)
            {
                this.installResources(fromDirectoryAbPath, current - viewTotal, installTotal - viewTotal);
            }
            else
            {
                this.installMedia(fromDirectoryAbPath, current - installTotal, total - installTotal);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().SQLTAGSERROR))
            {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "install()", e);
            }
            { JR.Throw(e); return; }
        }
        }
    

        public void installViews(AbPath fromDirectoryAbPath, AbPath toDirectoryAbPath, int32 current, int32 total)
        {
        FileUtil.getInstance().copyDirectoryPortion(fromDirectoryAbPath, toDirectoryAbPath, true, false, current, total);
        }
    

        public void installResources(AbPath fromDirectoryAbPath, int32 current, int32 total)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(JR.toString(fromDirectoryAbPath));
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        stringBuffer.append_("Resources");
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        AbPath installCategoryAbPath = new AbPath(JR.toString(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
        stringBuffer.delete_(0, stringBuffer.length());
        stringBuffer.append_(URLGLOBALS.getMainPath());
        stringBuffer.append_(this.getCurrentHomeHostNamePath());
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        stringBuffer.append_(this.getCategoryPath());
        AbPath categoryAbPath = new AbPath(JR.toString(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
        FileUtil.getInstance().copyDirectoryPortion(installCategoryAbPath, categoryAbPath, true, false, current, total);
        }
    

        public void installMedia(AbPath fromDirectoryAbPath, int32 current, int32 total)
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(JR.toString(fromDirectoryAbPath));
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().TEMPLATEPATH);
        stringBuffer.append_("images");
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        AbPath viewStoreImagesDirectoryAbPath = new AbPath(JR.toString(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
        AbPath storeAbPath = new AbPath(JR.cat(JR.str(URLGLOBALS.getWebappPath()), JR.str(this.getCurrentHomeHostNamePath())), StringUtil.getInstance().EMPTY_STRING);
        FileUtil.getInstance().copyDirectoryPortion(viewStoreImagesDirectoryAbPath, storeAbPath, true, false, current, total);
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList dataVector = new BasicArrayListD();
        dataVector.add(this.name);
        dataVector.add(this.homeHostName);
        dataVector.add(JR.toString(this.homeHostNamePath));
        dataVector.add(this.hostName);
        dataVector.add(JR.toString(this.hostNamePath));
        dataVector.add(this.testHomeHostName);
        dataVector.add(JR.toString(this.testHomeHostNamePath));
        dataVector.add(this.testHostName);
        dataVector.add(JR.toString(this.testHostNamePath));
        dataVector.add(JR.toString(this.imagePath));
        dataVector.add(JR.toString(this.staticPath));
        dataVector.add(JR.toString(this.categoryPath));
        dataVector.add(this.inventoryControl);
        ContextConfigurationDomDocumentMapping contextConfigurationDomDocumentMapping = new ContextConfigurationDomDocumentMapping(this.getContextConfigurationInterface());
        dataVector.add(contextConfigurationDomDocumentMapping.toDomDocumentString());
        dataVector.add(this.subStores);
        dataVector.add(this.tagLocation);
        dataVector.add(this.packageLocation);
        dataVector.add(this.ftp);
        dataVector.add(JR.toString(this.ftpPath));
        dataVector.add(this.ftpUserName);
        dataVector.add(this.ftpPassword);
        dataVector.add(this.testFtp);
        dataVector.add(JR.toString(this.testFtpPath));
        dataVector.add(this.testFtpUserName);
        dataVector.add(this.testFtpPassword);
        Calendar calendar = Calendar.getInstance();
        String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
        dataVector.add(time);
        dataVector.add(time);
        return dataVector;
        }
    

        public virtual HashMap toHashMap()
        {
        StoreFrontData storeFrontData = StoreFrontData.getInstance();
        HashMap dataHashMap = StdUtil.getInstance().createHashMap();
        dataHashMap.put(storeFrontData.NAME, this.name);
        dataHashMap.put(storeFrontData.HOMEHOSTNAME, this.homeHostName);
        dataHashMap.put(storeFrontData.HOMEHOSTNAMEPATH, JR.toString(this.homeHostNamePath));
        dataHashMap.put(storeFrontData.HOSTNAME, this.hostName);
        dataHashMap.put(storeFrontData.HOSTNAMEPATH, JR.toString(this.hostNamePath));
        dataHashMap.put(storeFrontData.TESTHOMEHOSTNAME, this.testHomeHostName);
        dataHashMap.put(storeFrontData.TESTHOMEHOSTNAMEPATH, JR.toString(this.testHomeHostNamePath));
        dataHashMap.put(storeFrontData.TESTHOSTNAME, this.testHostName);
        dataHashMap.put(storeFrontData.TESTHOSTNAMEPATH, JR.toString(this.testHostNamePath));
        dataHashMap.put(storeFrontData.IMAGEPATH, JR.toString(this.imagePath));
        dataHashMap.put(storeFrontData.STATICPATH, JR.toString(this.staticPath));
        dataHashMap.put(storeFrontData.CATEGORYPATH, JR.toString(this.categoryPath));
        dataHashMap.put(storeFrontData.INVENTORYCONTROL, this.inventoryControl);
        ContextConfigurationDomDocumentMapping contextConfigurationDomDocumentMapping = new ContextConfigurationDomDocumentMapping(this.getContextConfigurationInterface());
        dataHashMap.put(storeFrontData.CONFIGURATION, contextConfigurationDomDocumentMapping.toDomDocumentString());
        dataHashMap.put(storeFrontData.SUBSTORES, this.subStores);
        dataHashMap.put(storeFrontData.TAGLOCATION, this.tagLocation);
        dataHashMap.put(storeFrontData.PACKAGELOCATION, this.packageLocation);
        dataHashMap.put(storeFrontData.FTP, this.ftp);
        dataHashMap.put(storeFrontData.FTPPATH, JR.toString(this.ftpPath));
        dataHashMap.put(storeFrontData.FTPUSERNAME, this.ftpUserName);
        dataHashMap.put(storeFrontData.FTPPASSWORD, this.ftpPassword);
        dataHashMap.put(storeFrontData.TESTFTP, this.testFtp);
        dataHashMap.put(storeFrontData.TESTFTPPATH, JR.toString(this.testFtpPath));
        dataHashMap.put(storeFrontData.TESTFTPUSERNAME, this.testFtpUserName);
        dataHashMap.put(storeFrontData.TESTFTPPASSWORD, this.testFtpPassword);
        Calendar calendar = Calendar.getInstance();
        String time = JString.newString(JR.toString(JR.boxLong(calendar.getTimeInMillis())));
        dataHashMap.put(EntryData.getInstance().LASTMODIFIED, time);
        return dataHashMap;
        }
    

        public virtual Object getKey()
        {
        return ((Object)(this.getName()));
        }
    

        public virtual ContextConfigurationInterface getContextConfigurationInterface()
        {
        return this.contextConfigurationInterface;
        }
    

        public virtual void setContextConfigurationInterface(ContextConfigurationInterface contextConfigurationInterface)
        {
        this.contextConfigurationInterface = contextConfigurationInterface;
        }
    }
}

