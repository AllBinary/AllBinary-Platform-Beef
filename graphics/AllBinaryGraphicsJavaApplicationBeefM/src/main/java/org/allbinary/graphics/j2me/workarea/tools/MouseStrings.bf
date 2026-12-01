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

    public class MouseStrings
    {
        public String MOUSE_PRESSED;
        public String MOUSE_RELEASED;
        public String MOUSE_CLICKED;
        public String MOUSE_DRAGGED;
        public String MOUSE_MOVED;
        public String MOUSE_PRESSED_LABEL;
        public String MOUSE_RELEASED_LABEL;
        public String MOUSE_CLICKED_LABEL;
        public String MOUSE_DRAGGED_LABEL;
        public String MOUSE_MOVED_LABEL;
        public static MouseStrings instance;

        static this()
        {
            MouseStrings.instance = new MouseStrings();
        }

        public this()
        {
            this.jfields_MouseStrings();
        }

        public void jfields_MouseStrings()
        {
            this.MOUSE_PRESSED = "mousePressed";
            this.MOUSE_RELEASED = "mouseReleased";
            this.MOUSE_CLICKED = "mouseClicked";
            this.MOUSE_DRAGGED = "mouseDragged";
            this.MOUSE_MOVED = "mouseMoved";
            this.MOUSE_PRESSED_LABEL = JR.cat("MousePressed", JR.str(CommonSeps.getInstance().COLON_SEP));
            this.MOUSE_RELEASED_LABEL = JR.cat("MouseReleased", JR.str(CommonSeps.getInstance().COLON_SEP));
            this.MOUSE_CLICKED_LABEL = JR.cat("MouseClicked", JR.str(CommonSeps.getInstance().COLON_SEP));
            this.MOUSE_DRAGGED_LABEL = JR.cat("MouseDragged", JR.str(CommonSeps.getInstance().COLON_SEP));
            this.MOUSE_MOVED_LABEL = JR.cat("MouseMoved", JR.str(CommonSeps.getInstance().COLON_SEP));
        }
    

        public static MouseStrings getInstance()
        {
        return MouseStrings.instance;
        }
    }
}

