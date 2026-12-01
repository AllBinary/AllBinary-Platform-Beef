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

    public class ColorAverage
    {
        public float avgRed;
        public float avgGreen;
        public float avgBlue;
    

        public this()
        {
        this.setAvgRed(0);
        this.setAvgGreen(0);
        this.setAvgBlue(0);
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_("getAvgRed(): ");
        stringBuffer.appendfloat(this.getAvgRed());
        stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        stringBuffer.append_("getAvgRed(): ");
        stringBuffer.appendfloat(this.getAvgRed());
        stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        stringBuffer.append_("getAvgGreen(): ");
        stringBuffer.appendfloat(this.getAvgGreen());
        stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        return JR.toString(stringBuffer);
        }
    

        public virtual float getAvgRed()
        {
        return this.avgRed;
        }
    

        public virtual void setAvgRed(float avgRed)
        {
        this.avgRed = avgRed;
        }
    

        public virtual float getAvgGreen()
        {
        return this.avgGreen;
        }
    

        public virtual void setAvgGreen(float avgGreen)
        {
        this.avgGreen = avgGreen;
        }
    

        public virtual float getAvgBlue()
        {
        return this.avgBlue;
        }
    

        public virtual void setAvgBlue(float avgBlue)
        {
        this.avgBlue = avgBlue;
        }
    }
}

