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

    public class MeteredGameObject : MeteredGameObjectInterface
    {
        public Object[] ratios;
        public bool good;
        public bool dropping;
        public Object minX;
        public Object maxX;
        public Object y;
        public Object size;
        public String RATIOS_LABEL;
        public String IS_GOOD_LABEL;
        public String IS_DROPPPING_LABEL;

        public void jfields_MeteredGameObject()
        {
            this.good = false;
            this.dropping = false;
            this.RATIOS_LABEL = "Ratios: ";
            this.IS_GOOD_LABEL = "isGood: ";
            this.IS_DROPPPING_LABEL = "isDropping: ";
        }
    

        public this(BufferedImage[] bufferedImage, Object minX, Object maxX, Object y)
        {
            this.jfields_MeteredGameObject();
        this.setRatios(new Object[((int32)bufferedImage.Count)]);
        this.setMinX(minX);
        this.setMaxX(maxX);
        this.setY(y);
        this.setSize(maxX - minX);
        for (int32 index = 0; index < ((int32)bufferedImage.Count); index++)
        {
            double nominator = GraphicsAnalysisUtil.getNominator(bufferedImage[index], this.getMinX(), this.getMaxX(), this.getY());
            this.getRatios()[index] = JR.boxDouble(nominator / this.getSize());
        }
        if (this.getRatios()[((int32)bufferedImage.Count) - 1].doubleValue() > 0.93f)
        {
            this.setGood(true);
        }
        else
        {
            this.setGood(false);
        }
        if (this.getRatios()[((int32)bufferedImage.Count) - 1].doubleValue() < this.getRatios()[0].doubleValue())
        {
            this.setDropping(true);
        }
        else
        {
            this.setDropping(false);
        }
        }
    

        public virtual bool isGood()
        {
        return this.good;
        }
    

        public virtual void setGood(bool good)
        {
        this.good = good;
        }
    

        public virtual bool isDropping()
        {
        return this.dropping;
        }
    

        public virtual void setDropping(bool dropping)
        {
        this.dropping = dropping;
        }
    

        public virtual Object[] getRatios()
        {
        return this.ratios;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_(this.RATIOS_LABEL);
        for (int32 index = 0; index < ((int32)this.getRatios().Count); index++)
        {
            stringBuffer.append_(JR.toString(this.getRatios()[index]));
            if (index < (((int32)this.getRatios().Count) - 1))
            {
                stringBuffer.append_(commonSeps.COMMA_SEP);
            }
        }
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_(this.IS_GOOD_LABEL);
        stringBuffer.appendboolean(this.isGood());
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_(this.IS_DROPPPING_LABEL);
        stringBuffer.appendboolean(this.isDropping());
        return JR.toString(stringBuffer);
        }
    

        public virtual void setRatios(Object[] ratios)
        {
        this.ratios = ratios;
        }
    

        public virtual Object getMinX()
        {
        return this.minX;
        }
    

        public virtual void setMinX(Object minX)
        {
        this.minX = minX;
        }
    

        public virtual Object getMaxX()
        {
        return this.maxX;
        }
    

        public virtual void setMaxX(Object maxX)
        {
        this.maxX = maxX;
        }
    

        public virtual Object getY()
        {
        return this.y;
        }
    

        public virtual void setY(Object y)
        {
        this.y = y;
        }
    

        public virtual Object getSize()
        {
        return this.size;
        }
    

        public virtual void setSize(Object size)
        {
        this.size = size;
        }
    }
}

