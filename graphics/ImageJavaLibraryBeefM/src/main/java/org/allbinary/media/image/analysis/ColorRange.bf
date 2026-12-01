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

    public class ColorRange : ColorRangeInterface
    {
        public int32 minRed;
        public int32 maxRed;
        public int32 minGreen;
        public int32 maxGreen;
        public int32 minBlue;
        public int32 maxBlue;
    

        public this()
        {
        this.minRed = 0;
        this.maxRed = 0;
        this.minGreen = 0;
        this.maxGreen = 0;
        this.minBlue = 0;
        this.maxBlue = 0;
        }
    

        public virtual int32 getMinRed()
        {
        return this.minRed;
        }
    

        public virtual void setMinRed(int32 minRed)
        {
        this.minRed = minRed;
        }
    

        public virtual int32 getMaxRed()
        {
        return this.maxRed;
        }
    

        public virtual void setMaxRed(int32 maxRed)
        {
        this.maxRed = maxRed;
        }
    

        public virtual int32 getMinGreen()
        {
        return this.minGreen;
        }
    

        public virtual void setMinGreen(int32 minGreen)
        {
        this.minGreen = minGreen;
        }
    

        public virtual int32 getMaxGreen()
        {
        return this.maxGreen;
        }
    

        public virtual void setMaxGreen(int32 maxGreen)
        {
        this.maxGreen = maxGreen;
        }
    

        public virtual int32 getMinBlue()
        {
        return this.minBlue;
        }
    

        public virtual void setMinBlue(int32 minBlue)
        {
        this.minBlue = minBlue;
        }
    

        public virtual int32 getMaxBlue()
        {
        return this.maxBlue;
        }
    

        public virtual void setMaxBlue(int32 maxBlue)
        {
        this.maxBlue = maxBlue;
        }
    

        public virtual bool isInRange(Color color)
        {
        if ((((((color.getRed() >= this.getMinRed()) && (color.getRed() <= this.getMaxRed())) && (color.getGreen() >= this.getMinGreen())) && (color.getGreen() <= this.getMaxGreen())) && (color.getBlue() >= this.getMinBlue())) && (color.getBlue() <= this.getMaxBlue()))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("getMinRed(): ");
        stringBuffer.appendint(this.getMinRed());
        stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        stringBuffer.append_("getMaxRed(): ");
        stringBuffer.appendint(this.getMaxRed());
        stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        stringBuffer.append_("getMinGreen(): ");
        stringBuffer.appendint(this.getMinGreen());
        stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        stringBuffer.append_("getMaxGreen(): ");
        stringBuffer.appendint(this.getMaxGreen());
        stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        stringBuffer.append_("getMinBlue(): ");
        stringBuffer.appendint(this.getMinGreen());
        stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        stringBuffer.append_("getMaxBlue(): ");
        stringBuffer.appendint(this.getMaxBlue());
        return JR.toString(stringBuffer);
        }
    }
}

