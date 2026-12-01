// Generated Code Do Not Modify
//
// AllBinary Open License Version 1
// Copyright (c) 2026 AllBinary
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

    public class MIDPUtil
    {
        public static MIDPUtil instance;

        static this()
        {
            MIDPUtil.instance = new MIDPUtil();
        }

        public this()
        {
        }
    

        public static MIDPUtil getInstance()
        {
        return MIDPUtil.instance;
        }
    

        public virtual Image createImageWH(int32 width, int32 height)
        {
        return Image.createImageWH(width, height);
        }
    

        public virtual Image createImageFromByteArray(int8[] imageData, int32 imageOffset, int32 imageLength)
        {
        return Image.createImageFromByteArray(imageData, imageOffset, imageLength);
        }
    

        public virtual Image createImageFromInputStream(InputStream inputStream)
        {
        return Image.createImageFromInputStream(inputStream);
        }
    

        public virtual Player createPlayerFromInputStream(InputStream inputStream, String type)
        {
        return Manager.createPlayerFromInputStream(inputStream, type);
        }
    

        public virtual int32 appendItem(Form form, LcduiItem item)
        {
        return form.appendItem(item);
        }
    }
}

