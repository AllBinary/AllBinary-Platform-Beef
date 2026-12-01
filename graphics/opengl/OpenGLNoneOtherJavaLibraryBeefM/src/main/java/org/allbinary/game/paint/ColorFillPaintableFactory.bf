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

    public class ColorFillPaintableFactory
    {
        public static ColorFillPaintableFactory instance;

        static this()
        {
            ColorFillPaintableFactory.instance = new ColorFillPaintableFactory();
        }

        public this()
        {
        }
    

        public static ColorFillPaintableFactory getInstance()
        {
        return ColorFillPaintableFactory.instance;
        }
    

        public virtual ColorFillBasePaintable getInstance(BasicColor basicColor, bool forThreedCanvas)
        {
        GenericOperatingSystem operatingSystem = OperatingSystemFactory.getInstance().getOperatingSystemInstance();
        if (operatingSystem.isOverScan())
        {
            return new OverScanColorFillPaintable(basicColor);
        }
        else
        {
            return new ColorFillPaintable(basicColor);
        }
        }
    }
}

