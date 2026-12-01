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

    public class BasicColor
    {
        public String name;
        public int32 value;
        public float redComponent;
        public float greenComponent;
        public float blueComponent;
        public float alphaComponent;
        public int16 red;
        public int16 green;
        public int16 blue;
        public int16 alpha;
    

        public this(int32 alphaValue, int32 value, String name)
        {
        this.name = name;
        int32 tempValue = 0;
        BasicColorUtil basicColorUtil = BasicColorUtil.getInstance();
        if (basicColorUtil.isAlpha)
        {
            if (basicColorUtil.ffOpaque)
            {
                tempValue = alphaValue | value;
            }
            else
            {
                tempValue = 0x00000000 | value;
            }
        }
        else
        {
            tempValue = value;
        }
        int32 alphaInt = ((tempValue >> 24) & 255);
        this.alpha = ((int16)(alphaInt));
        this.alphaComponent = (((float)(alphaInt))) / 255;
        int32 redInt = ((tempValue >> 16) & 255);
        this.red = ((int16)(redInt));
        this.redComponent = (((float)(redInt))) / 255;
        int32 greenInt = ((tempValue >> 8) & 255);
        this.green = ((int16)(greenInt));
        this.greenComponent = (((float)(greenInt))) / 255;
        int32 blueInt = ((tempValue) & 255);
        this.blue = ((int16)(blueInt));
        this.blueComponent = (((float)(blueInt))) / 255;
        this.value = tempValue;
        }
    

        public virtual int32 intValue()
        {
        return this.value;
        }
    

        public virtual int32 toInt()
        {
        return this.value;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("BasicColor: ");
        stringBuffer.append_("Alpha: ");
        stringBuffer.appendshort(this.alpha);
        stringBuffer.append_(" Red: ");
        stringBuffer.appendshort(this.red);
        stringBuffer.append_(" Green: ");
        stringBuffer.appendshort(this.green);
        stringBuffer.append_(" Blue: ");
        stringBuffer.appendshort(this.blue);
        stringBuffer.append_(" Value: ");
        stringBuffer.appendint(this.value);
        return JR.toString(stringBuffer);
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual float getRedComponent()
        {
        return this.redComponent;
        }
    

        public virtual float getGreenComponent()
        {
        return this.greenComponent;
        }
    

        public virtual float getBlueComponent()
        {
        return this.blueComponent;
        }
    

        public virtual float getAlphaComponent()
        {
        return this.alphaComponent;
        }
    }
}

