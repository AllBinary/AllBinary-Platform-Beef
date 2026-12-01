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

    public class ScaleProperties
    {
        public float scaleX;
        public float scaleY;
        public int32 scaleWidth;
        public int32 scaleHeight;
        public bool shouldScale;
        public static ScaleProperties instance;

        static this()
        {
            ScaleProperties.instance = new ScaleProperties();
        }

        public this()
        {
            this.jfields_ScaleProperties();
        }

        public void jfields_ScaleProperties()
        {
            this.scaleX = 1.0f;
            this.scaleY = 1.0f;
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_(CommonLabels.getInstance().COLON_SEP).appendboolean(this.shouldScale).append_("scaleX: ").appendfloat(this.scaleX).append_("scaleY: ").appendfloat(this.scaleY).append_("scaleWidth: ").appendint(this.scaleWidth).append_("scaleHeight: ").appendint(this.scaleHeight));
        }
    }
}

