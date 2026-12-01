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

    public class ImageJ2SEUtil
    {
        public Color TRANSPARENT_COLOR;
        public static ImageJ2SEUtil instance;

        static this()
        {
            ImageJ2SEUtil.instance = new ImageJ2SEUtil();
        }

        public this()
        {
            this.jfields_ImageJ2SEUtil();
        }

        public void jfields_ImageJ2SEUtil()
        {
            this.TRANSPARENT_COLOR = new Color(0, 0, 0, 0);
        }
    

        public static ImageJ2SEUtil getInstance()
        {
        return ImageJ2SEUtil.instance;
        }
    }
}

