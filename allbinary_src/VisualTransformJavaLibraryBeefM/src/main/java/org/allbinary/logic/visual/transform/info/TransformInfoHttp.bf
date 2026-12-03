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

    public class TransformInfoHttp : TransformInfo, TransformInfoHttpInterface
    {
        public LogUtil logUtil;
        public AbContext abContext;

        public void jfields_TransformInfoHttp()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(HashMap propertiesHashMap, PageContext pageContext, bool crud) : base()
        {
            this.jfields_TransformInfoHttp();
        
        this.abContext = new AbContext(propertiesHashMap, pageContext);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Properties HashMap: ", JR.str(JR.toString(propertiesHashMap))), this, "Constructor(HashMap, PageContext, boolean)");
        }
        this.override_(propertiesHashMap);
        }
    

        public this(HttpServletRequest request, HashMap propertiesHashMap, PageContext pageContext) : base()
        {
            this.jfields_TransformInfoHttp();
        
        this.abContext = new AbContext(propertiesHashMap, pageContext);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Properties HashMap: ", JR.str(JR.toString(propertiesHashMap))), this, "Constructor(HttpServletRequest, HashMap, PageContext)");
        }
        this.set(new RequestParams(((HttpServletRequest)(Object)(request))).toHashMap());
        this.override_(propertiesHashMap);
        }
    

        public this(HashMap databaseHashMap, HashMap propertiesHashMap, PageContext pageContext) : base()
        {
            this.jfields_TransformInfoHttp();
        
        this.abContext = new AbContext(propertiesHashMap, pageContext);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Properties HashMap: ", JR.str(JR.toString(propertiesHashMap))), this, "Constructor(HashMap, HashMap, PageContext)");
        }
        this.set(databaseHashMap);
        }
    

        public this(HashMap propertiesHashMap, PageContext pageContext) : base()
        {
            this.jfields_TransformInfoHttp();
        
        this.abContext = new AbContext(propertiesHashMap, pageContext);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Properties HashMap: ", JR.str(JR.toString(propertiesHashMap))), this, "Constructor(HashMap, PageContext)");
        }
        this.set(propertiesHashMap);
        }
    

        public this(TransformInfoHttp parentViewOfThisTransformInfoInterface) : base()
        {
            this.jfields_TransformInfoHttp();
        
        this.abContext = new AbContext(parentViewOfThisTransformInfoInterface.getPropertiesHashMap(), parentViewOfThisTransformInfoInterface.getPageContext());
        }
    

        public void set(HashMap hashMap)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("Properties HashMap: ", JR.str(JR.toString(hashMap))), this, "set()");
        }
        TransformInfoData transformInfoData = TransformInfoData.getInstance();
        this.setName(((String)(Object)(hashMap.get(transformInfoData.NAME))));
        this.setStoreName(((String)(Object)(hashMap.get(StoreFrontData.getInstance().NAME))));
        this.setObjectFile(((String)(Object)(hashMap.get(transformInfoData.OBJECTFILENAME))));
        this.setObject(((String)(Object)(hashMap.get(transformInfoData.OBJECT))));
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        String objectConfigString = ((String)(Object)(hashMap.get(transformInfoData.OBJECTCONFIG)));
        if (stringValidationUtil.isValidRequired(objectConfigString, 10, AbSqlData.MAXBLOB))
        {
            this.setObjectConfig(objectConfigString);
        }
        else
        {
            this.setObjectConfig(JR.toString(new TransformInfoObjectConfig(this)));
        }
        if (!(stringValidationUtil.isEmpty(((String)(Object)(hashMap.get(transformInfoData.OBJECTCONFIGFILENAME))))))
        {
            this.setObjectConfigFile(((String)(Object)(hashMap.get(transformInfoData.OBJECTCONFIGFILENAME))));
        }
        this.setTemplateFile(((String)(Object)(hashMap.get(transformInfoData.TEMPLATEFILENAME))));
        this.setTemplate(((String)(Object)(hashMap.get(transformInfoData.TEMPLATE))));
        this.setDataFile(((String)(Object)(hashMap.get(transformInfoData.DATAFILENAME))));
        this.setData(((String)(Object)(hashMap.get(transformInfoData.DATA))));
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().TAGHELPERFACTORY))
        {
            this.logUtil.putF(this.log(), this, "set()");
        }
        }
    

        public virtual WeblisketSessionInterface getWeblisketSession()
        {
        return this.abContext.getWeblisketSession();
        }
    

        public virtual PageContext getPageContext()
        {
        return this.abContext.getPageContext();
        }
    

        public virtual HashMap getPropertiesHashMap()
        {
        return this.abContext.getPropertiesHashMap();
        }
    

        public override AbPath getTemplateFilePath()
        {
        return new AbPath(JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)), this.getTemplateFile());
        }
    

        public override AbPath getObjectConfigFilePath()
        {
        return new AbPath(JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)), this.getObjectConfigFile());
        }
    

        public override AbPath getDataFilePath()
        {
        return new AbPath(JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH)), this.getDataFile());
        }
    }
}

