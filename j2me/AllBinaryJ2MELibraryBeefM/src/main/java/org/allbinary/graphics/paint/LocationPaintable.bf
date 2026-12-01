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

    public class LocationPaintable : LocationPaintableInterface
    {
        public static LocationPaintable instance;

        static this()
        {
            LocationPaintable.instance = new LocationPaintable();
        }

        public this()
        {
        }
    

        public static LocationPaintable getInstance()
        {
        return LocationPaintable.instance;
        }
    

        public virtual void paintXY(Graphics graphics, int32 x, int32 y)
        {
        }
    }
}

