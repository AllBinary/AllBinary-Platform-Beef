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

    public class CustomTextAnimationFactory : AnimationInterfaceFactoryInterface
    {
        public LogUtil logUtil;
        public AnimationBehaviorFactory animationBehaviorFactory;
        public BasicColor basicColor;
        public String text;
        public int32 initScaleHeight;
        public int32 dx;
        public int32 dy;
        public Font font;
        public ScaleProperties scaleProperties;

        public void jfields_CustomTextAnimationFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicColor = BasicColorFactory.getInstance().BLACK;
            this.dx = 0;
            this.dy = 0;
        }
    

        public static CustomTextAnimationFactory createDXY(String text, int32 fontSize, int32 dx, int32 dy, AnimationBehaviorFactory animationBehaviorFactory)
        {
        CustomTextAnimationFactory customTextAnimationFactory = new CustomTextAnimationFactory(text, fontSize, animationBehaviorFactory);
        customTextAnimationFactory.dx = dx;
        customTextAnimationFactory.dy = dy;
        return customTextAnimationFactory;
        }
    

        public this(String text, int32 fontSize, AnimationBehaviorFactory animationBehaviorFactory)
        {
            this.jfields_CustomTextAnimationFactory();
        this.scaleProperties = new ScaleProperties();
        this.text = text;
        this.scaleProperties.scaleHeight = (fontSize) - (fontSize / 4);
        this.initScaleHeight = this.scaleProperties.scaleHeight;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.font = Font.getFont(Font.FACE_SYSTEM, Font.STYLE_PLAIN, this.initScaleHeight);
        }
    

        public virtual Animation getInstance(int32 instanceId)
        {
        CustomTextAnimation customTextAnimation = null;
        if ((this.dx != 0) || (this.dy != 0))
        {
            customTextAnimation = new AdjustCustomTextAnimation(this.text, this.scaleProperties.scaleHeight, this.dx, this.dy, this.animationBehaviorFactory.getOrCreateInstance());
        }
        else
        {
            customTextAnimation = new CustomTextAnimation(this.text, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance());
        }
        customTextAnimation.setBasicColorP(this.basicColor);
        return customTextAnimation;
        }
    

        public virtual void setInitialScale(ScaleProperties scaleProperties)
        {
        }
    

        public virtual int32 getWidth()
        {
        return this.font.stringWidth(this.text);
        }
    

        public virtual int32 getHeight()
        {
        return this.font.getHeight();
        }
    }
}

