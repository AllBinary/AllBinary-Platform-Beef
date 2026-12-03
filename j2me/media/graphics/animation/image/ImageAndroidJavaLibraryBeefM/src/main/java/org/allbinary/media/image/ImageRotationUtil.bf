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

    public class ImageRotationUtil
    {
        public Matrix matrix;
        public int32 anchor;
        public static ImageRotationUtil instance;

        static this()
        {
            ImageRotationUtil.instance = new ImageRotationUtil();
        }

        public void jfields_ImageRotationUtil()
        {
            this.matrix = new Matrix();
            this.anchor = Anchor.TOP_LEFT;
        }
    

        public static ImageRotationUtil getInstance()
        {
        return ImageRotationUtil.instance;
        }
    

        public this()
        {
            this.jfields_ImageRotationUtil();
        }
    

        public virtual Image createRotatedImage(Image originalImage, int32 rotationInDegrees)
        {
        Image image = ImageCreationUtil.getInstance().createImageWH(originalImage.getWidth(), originalImage.getHeight());
        if (image.isMutable())
        {
            Bitmap bitmap = (((AndroidImageInterface)(Object)(image))).getBitmap();
            int32 width = bitmap.getWidth();
            int32 height = bitmap.getHeight();
            this.matrix.setRotate(((float)(rotationInDegrees)), ((float)((width >> 1))), ((float)((height >> 1))));
            Canvas canvas = (((AndroidImageInterface)(Object)(image))).getCanvas();
            canvas.concat(this.matrix);
            image.getGraphics().drawImage(originalImage, 0, 0, this.anchor);
            return image;
        }
        else
        {
            { JR.Throw(new JException("Not Mutable")); return default; }
        }
        }
    }
}

