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

    public class ImageFactory
    {
        public static ImageFactory instance;

        static this()
        {
            ImageFactory.instance = new ImageFactory();
        }

        public this()
        {
        }
    

        public static ImageFactory getInstance()
        {
        return ImageFactory.instance;
        }
    

        public virtual Image createImageUrl(String url)
        {
        return Image.createImage(url);
        }
    

        public virtual Image createImage(String caller, int32 width, int32 height)
        {
        return MIDPUtil.getInstance().createImageWH(width, height);
        }
    

        public virtual Image createImageFromInputStream(Object key, InputStream inputStream)
        {
        Image image = MIDPUtil.getInstance().createImageFromInputStream(inputStream);
        return image;
        }
    

        public virtual Image createImageFromInputStream(InputStream inputStream)
        {
        return MIDPUtil.getInstance().createImageFromInputStream(inputStream);
        }
    }
}

