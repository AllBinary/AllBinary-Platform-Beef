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

    public class ThemeValidation : ThemeInterface, ValidationInterface, DomNodeInterface, CompositeTransformInfoInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public TransformInfoInterface transformInfoInterface;
        public ValidationInterface styleValidationInterface;
        public String themeName;
        public String themePreviewImageName;
        public AbPath webAppAbPath;
        public AbPath categoryAbPath;
        public AbPath fileAbPath;

        public void jfields_ThemeValidation()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface, CssStyleValidation cssStyleValidation, String categoryThemePath)
        {
            this.jfields_ThemeValidation();
        this.transformInfoInterface = transformInfoInterface;
        AbPathData pathData = AbPathData.getInstance();
        PathUtil pathUtil = PathUtil.getInstance();
        this.categoryAbPath = pathUtil.removeNameFromPath(categoryThemePath);
        this.themeName = pathData.getNameFromPath(categoryThemePath);
        this.styleValidationInterface = cssStyleValidation;
        this.init();
        }
    

        public this(TransformInfoInterface transformInfoInterface, HashMap hashMap)
        {
            this.jfields_ThemeValidation();
        this.transformInfoInterface = transformInfoInterface;
        AbPath categoryThemeAbPath = new AbPath(((String)(Object)(hashMap.get(ThemeData.getInstance().PATH))), StringUtil.getInstance().EMPTY_STRING);
        AbPathData pathData = AbPathData.getInstance();
        PathUtil pathUtil = PathUtil.getInstance();
        this.categoryAbPath = pathUtil.removeNameFromPath(JR.toString(categoryThemeAbPath));
        this.themeName = pathData.getNameFromPath(JR.toString(categoryThemeAbPath));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_("CategoryThemePath: ");
            stringBuffer.append_(JR.toString(categoryThemeAbPath));
            stringBuffer.append_(" & CategoryPath: ");
            stringBuffer.append_(JR.toString(this.categoryAbPath));
            stringBuffer.append_(" & ThemeName: ");
            stringBuffer.append_(this.themeName);
            this.logUtil.putF("Http Request Constructor", this, JR.toString(stringBuffer));
        }
        this.init();
        }
    

        public this(StoreThemeCategoryInterface storeThemeCategoryInterface, Node node)
        {
            this.jfields_ThemeValidation();
        this.transformInfoInterface = storeThemeCategoryInterface.getTransformInfoInterface();
        this.categoryAbPath = storeThemeCategoryInterface.getPath();
        Node themeNameNode = DomSearchHelper.getNode(ThemeData.getInstance().NAME, node.getChildNodes());
        Node valueNode = DomSearchHelper.getNode(DomData.VALUE, themeNameNode.getChildNodes());
        this.themeName = DomNodeHelper.getTextNodeValue(valueNode);
        Node previewImageNameNode = DomSearchHelper.getNode(ThemeData.getInstance().PREVIEW_IMAGE_NAME, node.getChildNodes());
        Node previewImageNameValueNode = DomSearchHelper.getNode(DomData.VALUE, previewImageNameNode.getChildNodes());
        this.themePreviewImageName = DomNodeHelper.getTextNodeValue(previewImageNameValueNode);
        this.webAppAbPath = storeThemeCategoryInterface.getWebAppPath();
        this.init(storeThemeCategoryInterface);
        }
    

        public void init()
        {
        CategoryFactoryInterface categoryFactoryInterface = new StoreThemeCategoryFactory(this.getTransformInfoInterface());
        CategoryLoaderInterface categoryLoaderInterface = CategoryLoaderFactory.getInstance(categoryFactoryInterface);
        StoreThemeCategoryInterface rootStoreThemeCategoryInterface = ((StoreThemeCategoryInterface)(Object)(categoryFactoryInterface.getRootInstance()));
        this.init(rootStoreThemeCategoryInterface);
        }
    

        public void init(StoreThemeCategoryInterface storeThemeCategoryInterface)
        {
        this.fileAbPath = new AbPath(JR.cat(JR.str(JR.toString(storeThemeCategoryInterface.getRootFilePath())), JR.str(JR.toString(this.categoryAbPath))), StringUtil.getInstance().EMPTY_STRING);
        this.webAppAbPath = storeThemeCategoryInterface.getWebAppPath();
        }
    

        public virtual TransformInfoInterface getTransformInfoInterface()
        {
        return this.transformInfoInterface;
        }
    

        public virtual String getName()
        {
        return this.themeName;
        }
    

        public virtual String getPreviewImageName()
        {
        return this.themePreviewImageName;
        }
    

        public virtual String getPreviewImagePath()
        {
        return JR.cat(JR.str(JR.toString(this.webAppAbPath)), JR.str(JR.toString(this.categoryAbPath)));
        }
    

        public virtual String getPath()
        {
        return JR.toString(this.categoryAbPath);
        }
    

        public virtual CssStyleValidation getCssStyleValidation()
        {
        if (this.styleValidationInterface == null)
        {
            AbPath cssStyleFileAbPath = new AbPath(JR.toString(this.fileAbPath), JR.cat(JR.cat(JR.str(this.themeName), JR.str(AbPathData.getInstance().EXTENSION_SEP)), JR.str(CategoryData.getInstance().UNCRYPTED_EXTENSION)));
            CryptFileReader cryptFileReader = new CryptFileReader(CategoryData.getInstance().UNCRYPTED_EXTENSION, CategoryData.getInstance().ENCRYPTED_EXTENSION);
            Document document = DomDocumentHelper.create(cryptFileReader.get(cssStyleFileAbPath));
            this.styleValidationInterface = new CssStyleValidation(document);
        }
        return ((CssStyleValidation)(Object)(this.styleValidationInterface));
        }
    

        public virtual Object isValid()
        {
        {
            Object isValid = true;
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.IS_VALID);
            }
            if (!(StringValidationUtil.getInstance().isValidRequired(JR.toString(this.categoryAbPath), AbSqlData.MINSTRING, AbSqlData.MAXSTRING)))
            {
                isValid = false;
            }
            if (!(StringValidationUtil.getInstance().isValidRequired(this.themeName, AbSqlData.MINSTRING, AbSqlData.MAXSTRING)))
            {
                isValid = false;
            }
            if (!(this.getCssStyleValidation().isValid().booleanValue()))
            {
                isValid = false;
            }
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
            {
                this.logUtil.putF(JR.cat("End: ", JR.str(isValid)), this, this.commonStrings.IS_VALID);
            }
            return isValid;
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
            stringBuffer.append_("Theme Validation Error");
            return JR.toString(stringBuffer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEWERROR))
            {
                this.logUtil.put("Failed to generate validation error info", this, "validationInfo()", e);
            }
            return "Error Validating Form";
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
    

        public virtual Object getKey()
        {
        return ((Object)(this.getName()));
        }
    

        public virtual BasicArrayList toVector()
        {
        BasicArrayList vector = new BasicArrayListD();
        vector.add(this.getName());
        vector.add(this.getPath());
        vector.add(this.getPreviewImageName());
        vector.add(this.getPreviewImagePath());
        return vector;
        }
    

        public virtual HashMap toHashMap()
        {
        ThemeData themeData = ThemeData.getInstance();
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(themeData.NAME, this.getName());
        hashMap.put(themeData.PATH, this.getPath());
        hashMap.put(themeData.PREVIEW_IMAGE_NAME, this.getPreviewImageName());
        hashMap.put(themeData.PREVIEW_IMAGE_PATH, this.getPreviewImagePath());
        return hashMap;
        }
    

        public virtual Node toXmlNode(Document document)
        {
        Node node = ModDomHelper.createNameValueNodes(document, ThemeData.getInstance().NAME, this.toHashMap());
        DomNodeInterface domNodeInterface = ((DomNodeInterface)(Object)(this.getCssStyleValidation()));
        node.appendChild(domNodeInterface.toXmlNode(document));
        return node;
        }
    }
}

