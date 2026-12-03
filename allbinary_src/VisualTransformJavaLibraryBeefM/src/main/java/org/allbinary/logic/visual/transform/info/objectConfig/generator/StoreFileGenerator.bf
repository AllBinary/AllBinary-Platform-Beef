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

    public class StoreFileGenerator : TransformInfoObjectConfigGenerator
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String output;
        public AbPath fileAbPath;
        public AbFile file;

        public void jfields_StoreFileGenerator()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(TransformInfoInterface transformInfoInterface)
        {
            this.jfields_StoreFileGenerator();
        TransformInfoHttpInterface httpTransformInfoInterface = ((TransformInfoHttpInterface)(Object)(transformInfoInterface));
        WeblisketSession weblisketSession = new WeblisketSession(httpTransformInfoInterface.getPropertiesHashMap(), httpTransformInfoInterface.getPageContext());
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(URLGLOBALS.getWebappPath());
        stringBuffer.append_(weblisketSession.getStoreName());
        stringBuffer.append_(AbPathData.getInstance().SEPARATOR);
        AbPath abPath = new AbPath(JR.toString(stringBuffer), StringUtil.getInstance().EMPTY_STRING);
        String fileName = ((String)(Object)(httpTransformInfoInterface.getPropertiesHashMap().get(InputOutputTypeData.getInstance().FILE)));
        StringValidationUtil stringValidationUtil = StringValidationUtil.getInstance();
        if (stringValidationUtil.isEmpty(fileName))
        {
            TransformInfoHttpStoreInterface transformInfoHttpStoreInterface = ((TransformInfoHttpStoreInterface)(Object)(transformInfoInterface));
            fileName = JString.substring(transformInfoInterface.getName(), JString.length(transformInfoHttpStoreInterface.getStoreName()) + 1);
            HashMap outputMappingHashMap = StdUtil.getInstance().createHashMap();
            outputMappingHashMap.put(TransformInfosData.getInstance().PREVIEW, "Preview");
            outputMappingHashMap.put(TransformInfosData.getInstance().SMALL_PREVIEW, "SmallPreview");
            outputMappingHashMap.put(CommonSeps.getInstance().SPACE, StringUtil.getInstance().EMPTY_STRING);
            Replace replace = new Replace(outputMappingHashMap);
            fileName = replace.all(fileName);
        }
        if (stringValidationUtil.isEmpty(fileName))
        {
            { JR.Throw(new JException("TransformInfoObjectConfigGenerator FileName Not Specified")); return; }
        }
        String tempOutput = ((String)(Object)(httpTransformInfoInterface.getPropertiesHashMap().get(InputOutputTypeData.getInstance().NAME)));
        if (stringValidationUtil.isEmpty(tempOutput))
        {
            tempOutput = InputOutputTypeData.getInstance().DEFAULT;
        }
        this.output = tempOutput;
        if (stringValidationUtil.isEmpty(this.output))
        {
            { JR.Throw(new JException("TransformInfoObjectConfigGenerator Output=extension Not Specified")); return; }
        }
        stringBuffer = new StringMaker();
        stringBuffer.append_(fileName);
        stringBuffer.append_(AbPathData.getInstance().EXTENSION_SEP);
        stringBuffer.append_(this.output);
        abPath = new AbPath(JR.toString(abPath), JR.toString(stringBuffer));
        this.fileAbPath = abPath;
        this.file = AbFile.createAbFileFromAbPath(this.fileAbPath);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF(JR.cat("File: ", JR.str(JR.toString(this.fileAbPath))), this, this.commonStrings.CONSTRUCTOR);
        }
        }
    

        public override String process(String input)
        {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF("Processing", this, this.commonStrings.PROCESS);
        }
        if (!(this.file.exists()))
        {
            this.file.createNewFile();
        }
        if (this.file.exists())
        {
            InputStream inputStream = new ByteArrayInputStream(JString.getBytes(input));
            FileUtil.getInstance().write(inputStream, this.file);
        }
        else
        {
            { JR.Throw(new JException(JR.cat("Could Not Create: ", JR.str(JR.toString(this.fileAbPath))))); return default; }
        }
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().VIEW))
        {
            this.logUtil.putF("Processed", this, this.commonStrings.PROCESS);
        }
        return StringUtil.getInstance().EMPTY_STRING;
        }
    }
}

