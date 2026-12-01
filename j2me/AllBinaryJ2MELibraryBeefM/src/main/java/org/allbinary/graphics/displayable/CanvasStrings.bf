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

    public class CanvasStrings
    {
        public String CONSTRUCTOR;
        public String PAUSE;
        public String UN_PAUSE;
        public String SET_FULL_SCREEN_MODE;
        public String SIZE_CHANGED;
        public String SCALED_IMAGES;
        public String PAINT;
        public String ON_DISPLAY_CHANGE_EVENT;
        public String UPDATE_MEASUREMENT;
        public String FD_WIDTH;
        public String FD_HEIGHT;
        public BasicArrayList EMPTY_CHILD_NAME_LIST;
        public String ABOUT;
        public String OPTIONS;
        public String FONT_ATLAS;
        public String OBJ_MODEL;
        public String MD2_MODEL;
        public String _PNG;
        public static CanvasStrings instance;

        static this()
        {
            CanvasStrings.instance = new CanvasStrings();
        }

        public this()
        {
            this.jfields_CanvasStrings();
        }

        public void jfields_CanvasStrings()
        {
            this.CONSTRUCTOR = "MyCanvas::MyCanvas";
            this.PAUSE = "MyCanvas::pause";
            this.UN_PAUSE = "MyCanvas::unPause";
            this.SET_FULL_SCREEN_MODE = "setFullScreenMode";
            this.SIZE_CHANGED = "sizeChanged";
            this.SCALED_IMAGES = "scaledImages";
            this.PAINT = "paint";
            this.ON_DISPLAY_CHANGE_EVENT = "onDisplayChangeEvent";
            this.UPDATE_MEASUREMENT = "updateMeasurement";
            this.FD_WIDTH = " font/display width: ";
            this.FD_HEIGHT = " font/display height: ";
            this.EMPTY_CHILD_NAME_LIST = BasicArrayListUtil.getInstance().getImmutableInstance();
            this.ABOUT = "About";
            this.OPTIONS = "Options";
            this.FONT_ATLAS = "/font.png";
            this.OBJ_MODEL = "_obj";
            this.MD2_MODEL = "_md2";
            this._PNG = ".png";
        }
    

        public static CanvasStrings getInstance()
        {
        return CanvasStrings.instance;
        }
    }
}

