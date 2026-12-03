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

    public class RootStoreThemeCategoryProperties : RootStoreCategoryProperties
    {
    

        public this(TransformInfoInterface transformInfoInterface) : base(transformInfoInterface)
        {
        
        }
    

        public this(TransformInfoInterface transformInfoInterface, AbPath abPath) : base(transformInfoInterface, abPath)
        {
        
        }
    

        public this(TransformInfoInterface transformInfoInterface, Node node) : base(transformInfoInterface, node)
        {
        
        }
    

        public this(TransformInfoInterface transformInfoInterface, HashMap categoryPropertiesHashMap) : base(transformInfoInterface, categoryPropertiesHashMap)
        {
        
        }
    

        public override void initPath()
        {
        TransformInfoHttpStoreInterface transformInfoHttpStoreInterface = ((TransformInfoHttpStoreInterface)(Object)(this.transformInfoInterface));
        StoreFrontInterface storeFrontInterface = StoreFrontFactory.getInstance(transformInfoHttpStoreInterface.getStoreName());
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().XSLPATH);
        stringBuffer.append_(storeFrontInterface.getName());
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        stringBuffer.append_(FREEBLISKET_PATH_GLOBALS.getInstance().THEMEPATH);
        AbPath abPath = new AbPath(JR.toString(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
        HttpServletRequest httpServletRequest = ((HttpServletRequest)(Object)(transformInfoHttpStoreInterface.getPageContext().getRequest()));
        this.webAppAbPath = new AbPath(JR.cat(JR.str(httpServletRequest.getContextPath()), JR.str(JR.toString(abPath))), StringUtil.getInstance().EMPTY_STRING);
        this.setRootFilePath(new AbPath(JR.cat(JR.str(URLGLOBALS.getMainPath()), JR.str(JR.toString(abPath))), StringUtil.getInstance().EMPTY_STRING));
        }
    }
}

