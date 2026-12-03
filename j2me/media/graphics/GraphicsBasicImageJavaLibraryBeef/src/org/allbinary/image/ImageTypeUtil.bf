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

    public class ImageTypeUtil
    {
        public String PNG;
        public String JPG;
        public String GIF;
        public BasicArrayList list;
        public static ImageTypeUtil SINGLETON;

        static this()
        {
            ImageTypeUtil.SINGLETON = new ImageTypeUtil();
        }

        public void jfields_ImageTypeUtil()
        {
            this.PNG = "png";
            this.JPG = "jpg";
            this.GIF = "gif";
            this.list = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_ImageTypeUtil();
        this.list.add(this.JPG);
        this.list.add(this.GIF);
        this.list.add(this.PNG);
        }
    

        public virtual bool isSupported(String mediaFileType)
        {
            var mediaFileType = mediaFileType;
        mediaFileType = JString.toLowerCase(mediaFileType);
        for (int32 index = this.list.size() - 1; index >= 0; index--)
        {
            String name = ((String)(Object)(this.list.objectArray[index]));
            if (JString.compareTo(mediaFileType, name) == 0)
            {
                return true;
            }
        }
        return false;
        }
    

        public static ImageTypeUtil getInstance()
        {
        return ImageTypeUtil.SINGLETON;
        }
    }
}

