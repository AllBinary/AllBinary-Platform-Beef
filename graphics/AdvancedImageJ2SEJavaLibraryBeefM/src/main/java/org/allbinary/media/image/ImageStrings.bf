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

    public class ImageStrings
    {
        public String PNG;
        public String PNG_EXTENSION;
        public static ImageStrings instance;

        static this()
        {
            ImageStrings.instance = new ImageStrings();
        }

        public this()
        {
            this.jfields_ImageStrings();
        }

        public void jfields_ImageStrings()
        {
            this.PNG = "PNG";
            this.PNG_EXTENSION = ".png";
        }
    

        public static ImageStrings getInstance()
        {
        return ImageStrings.instance;
        }
    }
}

