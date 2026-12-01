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

    public class MediaDataFactory
    {
        public MediaData AVI;
        public MediaData BMP;
        public MediaData CEL;
        public MediaData FITS;
        public MediaData FLI;
        public MediaData GBR;
        public MediaData GIF;
        public MediaData GIH;
        public MediaData JPG;
        public MediaData PIX;
        public MediaData PNG;
        public MediaData PNM;
        public MediaData PSD;
        public MediaData PSP;
        public MediaData PS;
        public MediaData SGI;
        public MediaData SWF;
        public MediaData TGA;
        public MediaData TIFF;
        public MediaData WMF;
        public static MediaDataFactory instance;

        static this()
        {
            MediaDataFactory.instance = new MediaDataFactory();
        }

        public this()
        {
            this.jfields_MediaDataFactory();
        }

        public void jfields_MediaDataFactory()
        {
            this.AVI = new MediaData("avi");
            this.BMP = new MediaData("bmp");
            this.CEL = new MediaData("cel");
            this.FITS = new MediaData("fits");
            this.FLI = new MediaData("fli");
            this.GBR = new MediaData("gbr");
            this.GIF = new MediaData("gif");
            this.GIH = new MediaData("gih");
            this.JPG = new MediaData("jpg");
            this.PIX = new MediaData("pix");
            this.PNG = new MediaData("png");
            this.PNM = new MediaData("pnm");
            this.PSD = new MediaData("psd");
            this.PSP = new MediaData("psp");
            this.PS = new MediaData("ps");
            this.SGI = new MediaData("SGI");
            this.SWF = new MediaData("swf");
            this.TGA = new MediaData("tga");
            this.TIFF = new MediaData("tiff");
            this.WMF = new MediaData("wmf");
        }
    

        public static MediaDataFactory getInstance()
        {
        return MediaDataFactory.instance;
        }
    }
}

