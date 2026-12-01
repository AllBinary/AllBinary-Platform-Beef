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

    public class MyFormUtil
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public Rectangle popupMenuRectangle;
        public static MyFormUtil instance;

        static this()
        {
            MyFormUtil.instance = new MyFormUtil();
        }

        public this()
        {
            this.jfields_MyFormUtil();
        }

        public void jfields_MyFormUtil()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.popupMenuRectangle = RectangleFactory.SINGLETON;
        }
    

        public static MyFormUtil getInstance()
        {
        return MyFormUtil.instance;
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        DisplayInfoSingleton displayInfo = DisplayInfoSingleton.getInstance();
        Features features = Features.getInstance();
        bool isOpenGL = features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL);
        int32 TOTAL_CHAR_WIDTH = ((SWTJOGLProcessor.getInstance().isJOGL() && isOpenGL) ? (2) : (3));
        int32 width = MyFontProcessor.defaultStringWidth(font, TOTAL_CHAR_WIDTH);
        PointFactory pointFactory = PointFactory.getInstance();
        if (displayInfo.getLastHeight() < 320)
        {
            this.popupMenuRectangle = new Rectangle(pointFactory.createXY(0, 25), width, (font.getHeight() * 4) + 2);
        }
        else
        {
            this.popupMenuRectangle = new Rectangle(pointFactory.createXY(0, displayInfo.getLastHalfHeight() - 70), width, (font.getHeight() * 5));
        }
        }
    

        public virtual Rectangle getPopupMenuRectangle()
        {
        return this.popupMenuRectangle;
        }
    }
}

