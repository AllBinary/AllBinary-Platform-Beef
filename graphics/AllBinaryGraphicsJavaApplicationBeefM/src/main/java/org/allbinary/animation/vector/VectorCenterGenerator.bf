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

    public class VectorCenterGenerator
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public int32 minX;
        public int32 minY;
        public int32 maxX;
        public int32 maxY;
        public int32 dx;
        public int32 dy;
        public int32 width;
        public int32 height;

        public void jfields_VectorCenterGenerator()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.minX = JInteger.MAX_VALUE;
            this.minY = JInteger.MAX_VALUE;
            this.maxX = JInteger.MIN_VALUE;
            this.maxY = JInteger.MIN_VALUE;
            this.dx = 0;
            this.dy = 0;
        }
    

        public this()
        {
            this.jfields_VectorCenterGenerator();
        }
    

        public virtual void calculate(HashMap hashMap)
        {
        Object[] graphicItemArray = hashMap.keySet().toArray();
        int32 size = ((int32)graphicItemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            GraphicItemInterface item = ((GraphicItemInterface)(Object)(hashMap.get(graphicItemArray[index])));
            if (JR.sameString(item.getName(), LinesGraphicItem.getStaticName()))
            {
                this.getInstance(item.getPointsInterface().getPoints());
            }
        }
        this.logUtil.putF(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat("minX: ", JR.str(this.minX)), " minY: "), JR.str(this.minY)), " maxX: "), JR.str(this.maxX)), " maxY: "), JR.str(this.maxY)), this, this.commonStrings.GET_INSTANCE);
        this.setWidth(this.maxX - this.minX);
        this.setHeight(this.maxY - this.minY);
        int32 max = this.getWidth();
        if (this.getHeight() > max)
        {
            max = this.getHeight();
        }
        int32 middle = max / 2;
        CommonLabels commonLabels = CommonLabels.getInstance();
        String s = JR.toString(new StringMaker().append_(commonLabels.WIDTH_LABEL).appendint(this.getWidth()).append_(commonLabels.HEIGHT_LABEL).appendint(this.getHeight()).append_(" max: ").appendint(max).append_(" middle: ").appendint(middle));
        this.logUtil.putF(s, this, this.commonStrings.GET_INSTANCE);
        int32 currentMiddleX = this.minX + (this.getWidth() / 2);
        int32 currentMiddleY = this.minY + (this.getHeight() / 2);
        this.dx = middle - currentMiddleX;
        this.dy = middle - currentMiddleY;
        }
    

        public virtual void transform(HashMap hashMap)
        {
        this.calculate(hashMap);
        this.logUtil.putF(JR.toString(new StringMaker().append_(" dx: ").appendint(this.dx).append_(" dy: ").appendint(this.dy)), this, this.commonStrings.GET_INSTANCE);
        Object[] graphicItemArray = hashMap.keySet().toArray();
        int32 size = ((int32)graphicItemArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            GraphicItemInterface item = ((GraphicItemInterface)(Object)(hashMap.get(graphicItemArray[index])));
            BasicArrayList list = VectorCenterGenerator.translate(item.getPointsInterface().getPoints(), this.dx, this.dy);
            Points newPoints = new Points();
            newPoints.addPoints(list);
            item.setPointsInterface(newPoints);
        }
        }
    

        public void getInstance(BasicArrayList pointVector)
        {
        {
            int32 size = pointVector.size();
            for (int32 index = 0; index < size; index++)
            {
                GPoint point = ((GPoint)(Object)(pointVector.get(index)));
                if (point.getX() < this.minX)
                {
                    this.minX = point.getX();
                }
                if (point.getX() > this.maxX)
                {
                    this.maxX = point.getX();
                }
                if (point.getY() < this.minY)
                {
                    this.minY = point.getY();
                }
                if (point.getY() > this.maxY)
                {
                    this.maxY = point.getY();
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.GET_INSTANCE, e);
            { JR.Throw(e); return; }
        }
        }
    

        public static BasicArrayList translate(BasicArrayList list, int32 x, int32 y)
        {
        BasicGraphicsPipeline graphicsPipe = new BasicGraphicsPipeline(list);
        graphicsPipe.createMatrix();
        graphicsPipe.translate(x, y);
        return graphicsPipe.getMatrix();
        }
    

        public virtual int32 getWidth()
        {
        return this.width;
        }
    

        public virtual void setWidth(int32 width)
        {
        this.width = width;
        }
    

        public virtual int32 getHeight()
        {
        return this.height;
        }
    

        public virtual void setHeight(int32 height)
        {
        this.height = height;
        }
    }
}

