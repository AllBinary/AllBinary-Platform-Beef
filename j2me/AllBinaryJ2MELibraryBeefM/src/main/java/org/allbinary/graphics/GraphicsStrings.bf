// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2025 AllBinary 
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

    public class GraphicsStrings
    {
        public String ANIMATION;
        public String ANGLE;
        public String MOVEMENT_ANGLE;
        public String ROTATION;
        public String OPACITY;
        public String HTML;
        public String WIDTH;
        public String HEIGHT;
        public static GraphicsStrings instance;

        static this()
        {
            GraphicsStrings.instance = new GraphicsStrings();
        }

        public this()
        {
            this.jfields_GraphicsStrings();
        }

        public void jfields_GraphicsStrings()
        {
            this.ANIMATION = "animation";
            this.ANGLE = "angle";
            this.MOVEMENT_ANGLE = "movement_angle";
            this.ROTATION = "rotation";
            this.OPACITY = "opacity";
            this.HTML = "HTML";
            this.WIDTH = "width";
            this.HEIGHT = "height";
        }
    

        public static GraphicsStrings getInstance()
        {
        return GraphicsStrings.instance;
        }
    }
}

