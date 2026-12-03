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

    public class ColorFromEventUtil
    {
        public BasicColor YELLOW;
        public int32 COLOR_INT;
        public static ColorFromEventUtil instance;

        static this()
        {
            ColorFromEventUtil.instance = new ColorFromEventUtil();
        }

        public this()
        {
            this.jfields_ColorFromEventUtil();
        }

        public void jfields_ColorFromEventUtil()
        {
            this.YELLOW = BasicColorFactory.getInstance().YELLOW;
            this.COLOR_INT = this.YELLOW.intValue();
        }
    

        public static ColorFromEventUtil getInstance()
        {
        return ColorFromEventUtil.instance;
        }
    

        public virtual BasicColor getForegroundColor(AllBinaryGameCanvas gameCanvasInterface)
        {
        BasicColor color = this.YELLOW;
        GeographicMapCompositeInterface geographicMapCompositeInterface = ((GeographicMapCompositeInterface)(Object)(gameCanvasInterface.getLayerManager()));
        BasicGeographicMap geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface()[0];
        if (geographicMapInterface != null)
        {
            BasicColor foregroundBasicColor = geographicMapInterface.getForegroundBasicColor();
            color = foregroundBasicColor;
        }
        return color;
        }
    }
}

