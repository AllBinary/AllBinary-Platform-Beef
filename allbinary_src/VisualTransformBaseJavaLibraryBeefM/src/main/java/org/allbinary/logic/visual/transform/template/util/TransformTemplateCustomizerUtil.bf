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

    public class TransformTemplateCustomizerUtil
    {
        public LogUtil logUtil;
        public String CUSTOMIZER_NAME;
        public String BODY_VIEWNAMEKEY;
        public String TITLE_VIEWNAMEKEY;
        public String GLOBALS_NEW;
        public String GLOBALS_INSERT;
        public String GLOBALS_DELETE;
        public String GLOBALS_EDIT;
        public String GLOBALS_UPDATE;
        public static TransformTemplateCustomizerUtil instance;

        static this()
        {
            TransformTemplateCustomizerUtil.instance = new TransformTemplateCustomizerUtil();
        }

        public void jfields_TransformTemplateCustomizerUtil()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static TransformTemplateCustomizerUtil getInstance()
        {
        return TransformTemplateCustomizerUtil.instance;
        }
    

        public this()
        {
            this.jfields_TransformTemplateCustomizerUtil();
        CommonStrings commonStrings = CommonStrings.getInstance();
        String SPACE = CommonSeps.getInstance().SPACE;
        this.CUSTOMIZER_NAME = JR.cat(JR.str(SPACE), JR.str(CustomizerTransformInfoData.NAME));
        this.BODY_VIEWNAMEKEY = JR.cat(JR.str(SPACE), JR.str(BodyData.getInstance().VIEWNAMEKEY));
        this.TITLE_VIEWNAMEKEY = JR.cat(JR.str(SPACE), JR.str(TitleData.getInstance().VIEWNAMEKEY));
        this.GLOBALS_NEW = JR.cat(JR.str(GLOBALS2.NEW), JR.str(SPACE));
        this.GLOBALS_INSERT = JR.cat(JR.str(commonStrings.INSERT), JR.str(SPACE));
        this.GLOBALS_DELETE = JR.cat(JR.str(commonStrings.DELETE), JR.str(SPACE));
        this.GLOBALS_EDIT = JR.cat(JR.str(GLOBALS2.EDIT), JR.str(SPACE));
        this.GLOBALS_UPDATE = JR.cat(JR.str(commonStrings.UPDATE), JR.str(SPACE));
        }
    

        public virtual String getPageNameHack(String viewName, String storeName)
        {
        String SPACE = CommonSeps.getInstance().SPACE;
        String[] ONE_EMPTY_STRING_ARRAY = StringUtil.getInstance().ONE_EMPTY_STRING_ARRAY;
        HashMap hashMap = StdUtil.getInstance().createHashMap();
        hashMap.put(new String[] (JR.cat(JR.str(viewName), JR.str(SPACE))), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(new String[] (JR.cat(JR.str(storeName), JR.str(SPACE))), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(new String[] (this.CUSTOMIZER_NAME), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(new String[] (this.BODY_VIEWNAMEKEY), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(new String[] (this.TITLE_VIEWNAMEKEY), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(new String[] (this.GLOBALS_NEW), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(new String[] (this.GLOBALS_INSERT), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(new String[] (this.GLOBALS_DELETE), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(new String[] (this.GLOBALS_EDIT), ONE_EMPTY_STRING_ARRAY);
        hashMap.put(new String[] (this.GLOBALS_UPDATE), ONE_EMPTY_STRING_ARRAY);
        Replace replace = null;
        String rootViewName = replace.all(viewName);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("RootViewName for ObjectConfig: ", JR.str(rootViewName)), this, "getPageNameHack");
        }
        return rootViewName;
        }
    }
}

