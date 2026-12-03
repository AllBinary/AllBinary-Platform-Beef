// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class CustomTextBoxIndexedAnimationFactory : AnimationInterfaceFactoryInterface
    {
        public LogUtil logUtil;
        public ScaleProperties scaleProperties;
        public int32 maxLength;

        public void jfields_CustomTextBoxIndexedAnimationFactory()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this(int32 fontSize, int32 maxLength)
        {
            this.jfields_CustomTextBoxIndexedAnimationFactory();
        this.scaleProperties = new ScaleProperties();
        this.scaleProperties.scaleHeight = fontSize;
        this.maxLength = maxLength;
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        ABToGBUtil abToGBUtil = ABToGBUtil.getInstance();
        AllBinaryGameCanvas abCanvas = ((AllBinaryGameCanvas)(Object)(abToGBUtil.abCanvas));
        Font font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, this.scaleProperties.scaleHeight);
        CustomTextBox customTextBox = new CustomTextBox2(abCanvas.getCustomCommandListener(), StringUtil.getInstance().EMPTY_STRING, StringUtil.getInstance().EMPTY_STRING, this.maxLength, TextField.ANY, font, abCanvas.getLayerManager().getBackgroundBasicColor(), abCanvas.getLayerManager().getForegroundBasicColor());
        return new CustomTextBoxIndexedAnimation(customTextBox);
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        int32 fontSize = this.scaleProperties.scaleHeight;
        this.scaleProperties = scaleProperties;
        if (this.scaleProperties.scaleHeight < 6)
        {
            this.scaleProperties.scaleHeight = fontSize;
        }
        }
    }
}

