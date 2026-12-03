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

    public class AndroidImageUtil
    {
        public static AndroidImageUtil instance;

        static this()
        {
            AndroidImageUtil.instance = new AndroidImageUtil();
        }

        public this()
        {
        }
    

        public static AndroidImageUtil getInstance()
        {
        return AndroidImageUtil.instance;
        }
    

        public virtual void paintBitmap(Bitmap bitmap, Bitmap originalBitmap, Paint paint)
        {
        bitmap.eraseColor(Color.TRANSPARENT);
        Canvas canvas = new Canvas();
        canvas.setBitmap(bitmap);
        canvas.drawBitmap(originalBitmap, 0.0f, 0.0f, paint);
        }
    

        public virtual void paint(Image image, Image originalImage, Paint paint)
        {
        AndroidImageInterface androidImage = ((AndroidImageInterface)(Object)(image));
        androidImage.getBitmap().eraseColor(Color.TRANSPARENT);
        Canvas canvas = androidImage.getCanvas();
        AndroidImageInterface originalAndroidImage = ((AndroidImageInterface)(Object)(originalImage));
        canvas.drawBitmap(originalAndroidImage.getBitmap(), 0.0f, 0.0f, paint);
        }
    

        public virtual void rotate(Image image, Image originalImage, Matrix matrix, Paint paint)
        {
        AndroidImageInterface androidImage = ((AndroidImageInterface)(Object)(image));
        androidImage.getBitmap().eraseColor(Color.TRANSPARENT);
        Canvas canvas = androidImage.getCanvas();
        canvas.concat(matrix);
        AndroidImageInterface originalAndroidImage = ((AndroidImageInterface)(Object)(originalImage));
        canvas.drawBitmap(originalAndroidImage.getBitmap(), 0.0f, 0.0f, paint);
        }
    }
}

