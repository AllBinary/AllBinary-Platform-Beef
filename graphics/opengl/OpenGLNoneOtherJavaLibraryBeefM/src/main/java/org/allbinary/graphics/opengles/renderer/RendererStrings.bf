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

    public class RendererStrings
    {
        public String ON_SURFACE_CREATED;
        public String ON_SURFACE_CHANGED;
        public String ON_DRAW_FRAME;
        public String ON_DRAW_FRAME_THREED;
        public String ON_DRAW_FRAME_2D;
        public static RendererStrings instance;

        static this()
        {
            RendererStrings.instance = new RendererStrings();
        }

        public this()
        {
            this.jfields_RendererStrings();
        }

        public void jfields_RendererStrings()
        {
            this.ON_SURFACE_CREATED = "onSurfaceCreated";
            this.ON_SURFACE_CHANGED = "onSurfaceChanged";
            this.ON_DRAW_FRAME = "onDrawFrame";
            this.ON_DRAW_FRAME_THREED = "onDrawFrameThreed";
            this.ON_DRAW_FRAME_2D = "onDrawFrame2d";
        }
    

        public static RendererStrings getInstance()
        {
        return RendererStrings.instance;
        }
    }
}

