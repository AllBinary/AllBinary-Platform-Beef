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

    public class GeographicMapCellHistory : UpdateMyFontInterface
    {
        public LogUtil logUtil;
        public BooleanFactory booleanFactory;
        public BasicArrayList list;
        public BasicArrayList visitedList;
        public String MISSED_INFO;
        public Animation animation;
        public MyFontProcessor myFontProcessor;
        public int32 totalVisited;
        public int32 halfWidth;
        public int32 fontHeight;
        public int32 RED;
        public static GeographicMapCellHistory[] NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY;

        static this()
        {
            GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = new GeographicMapCellHistory[0];
        }

        public void jfields_GeographicMapCellHistory()
        {
            this.logUtil = LogUtil.getInstance();
            this.booleanFactory = BooleanFactory.getInstance();
            this.MISSED_INFO = "Missed";
            this.animation = new TextAnimation(this.MISSED_INFO, AnimationBehavior.getInstance());
            this.myFontProcessor = new UpdateMyFontProcessor(this);
            this.halfWidth = 0;
            this.fontHeight = 0;
            this.RED = BasicColorFactory.getInstance().RED.intValue();
        }
    

        public this()
        {
            this.jfields_GeographicMapCellHistory();
        this.list = new BasicArrayListD();
        this.visitedList = new BasicArrayListD();
        this.init();
        }
    

        public virtual void updateMeasurement(Graphics graphics)
        {
        Font font = graphics.getFont();
        this.fontHeight = font.getHeight();
        this.myFontProcessor = MyFontProcessor.getInstance();
        }
    

        public virtual int32 getTotalVisited()
        {
        return this.totalVisited;
        }
    

        public virtual int32 getTotalNotVisited()
        {
        return this.getSize() - this.totalVisited;
        }
    

        public virtual int32 getSize()
        {
        return this.list.size();
        }
    

        public virtual void trackAll(BasicArrayList list)
        {
        int32 size = list.size();
        this.list.ensureCapacity(size);
        this.visitedList.ensureCapacity(size);
        GeographicMapCellPosition geographicMapCellPosition = null;
        for (int32 index = 0; index < size; index++)
        {
            geographicMapCellPosition = ((GeographicMapCellPosition)(Object)(list.get(index)));
            this.track(geographicMapCellPosition);
        }
        }
    

        public virtual void track(GeographicMapCellPosition geographicMapCellPosition)
        {
        if (!(this.list.contains(geographicMapCellPosition)))
        {
            this.list.add(geographicMapCellPosition);
            this.visitedList.add(this.booleanFactory.FALSE);
        }
        }
    

        public virtual BasicArrayList getTracked()
        {
        return this.list;
        }
    

        public virtual BasicArrayList getVisited()
        {
        return this.visitedList;
        }
    

        public virtual GeographicMapCellPosition getAfterIfNotLast(GeographicMapCellPosition geographicMapCellPosition)
        {
        BasicArrayList localList = this.list;
        int32 index = localList.indexOf(geographicMapCellPosition);
        if (localList.size() > (index + 1))
        {
            return ((GeographicMapCellPosition)(Object)(localList.get(index + 1)));
        }
        return geographicMapCellPosition;
        }
    

        public virtual GeographicMapCellPosition getFirstUnvisited()
        {
        BasicArrayList localList = this.list;
        BasicArrayList localVisitedList = this.visitedList;
        int32 size = localVisitedList.size();
        Object value = null;
        for (int32 index = 0; index < size; index++)
        {
            value = ((Object)(this.visitedList.get(index)));
            if (JR.same(value, this.booleanFactory.FALSE))
            {
                return ((GeographicMapCellPosition)(Object)(localList.get(index)));
            }
        }
        return ((GeographicMapCellPosition)(Object)(localList.get(0)));
        }
    

        public virtual int32 getFirstUnvisitedIndex()
        {
        BasicArrayList localVisitedList = this.visitedList;
        int32 size = localVisitedList.size();
        Object value = null;
        for (int32 index = 0; index < size; index++)
        {
            value = ((Object)(this.visitedList.get(index)));
            if (JR.same(value, this.booleanFactory.FALSE))
            {
                return index;
            }
        }
        return 0;
        }
    

        public virtual BasicArrayList getInPathButNotTracked(BasicArrayList pathList)
        {
        BasicArrayList inPathButNotTrackedList = new BasicArrayListD();
        BasicArrayList localList = this.list;
        int32 size = pathList.size();
        GeographicMapCellPosition geographicMapCellPosition = null;
        for (int32 index = 0; index < size; index++)
        {
            geographicMapCellPosition = ((GeographicMapCellPosition)(Object)(pathList.get(index)));
            if (!(localList.contains(geographicMapCellPosition)))
            {
                inPathButNotTrackedList.add(geographicMapCellPosition);
            }
        }
        return inPathButNotTrackedList;
        }
    

        public virtual bool isVisited(GeographicMapCellPosition geographicMapCellPosition)
        {
        int32 index = this.list.indexOf(geographicMapCellPosition);
        if (index != (-1))
        {
            Object value = ((Object)(this.visitedList.get(index)));
            if (JR.same(value, this.booleanFactory.TRUE))
            {
                return true;
            }
        }
        else
        {
        }
        return false;
        }
    

        public virtual bool visit(GeographicMapCellPosition geographicMapCellPosition)
        {
        int32 index = this.list.indexOf(geographicMapCellPosition);
        Object value = null;
        if (index != (-1))
        {
            value = ((Object)(this.visitedList.get(index)));
            Object TRUE = this.booleanFactory.TRUE;
            if (!JR.same(value, TRUE))
            {
                this.visitedList.set(index, TRUE);
                this.totalVisited++;
                return true;
            }
        }
        else
        {
        }
        return false;
        }
    

        public virtual bool isAllVisited()
        {
        if (this.totalVisited == (this.getSize() - 1))
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool isAllVisited2()
        {
        if (this.totalVisited == this.getSize())
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool isPortionVisited(BasicDecimal basicDecimal)
        {
        int32 size = this.getSize();
        int32 numberRequired = (size << basicDecimal.getScaledFactor()) / (((int32)(basicDecimal.getUnscaled())));
        int32 numberNotVisited = (this.getSize() - 1) - this.totalVisited;
        if ((size - numberNotVisited) > numberRequired)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual void reset()
        {
        BasicArrayList localVisitedList = this.visitedList;
        Object localFalseBoolean = this.booleanFactory.FALSE;
        int32 size = localVisitedList.size();
        for (int32 index = size - 1; index >= 0; index--)
        {
            localVisitedList.set(index, localFalseBoolean);
        }
        this.totalVisited = 0;
        }
    

        public void paintNotVisitedRelativeToPoint(Graphics graphics, AllBinaryTiledLayer tiledLayer, GPoint point)
        {
        int32 x = point.getX() - tiledLayer.getXP();
        int32 y = point.getY() - tiledLayer.getYP();
        if (this.halfWidth == 0)
        {
            this.halfWidth = (graphics.getFont().stringWidth(this.MISSED_INFO) >> 1);
        }
        int32 height = 2 * this.fontHeight;
        this.animation.paintXY(graphics, x + this.halfWidth, y + (height));
        }
    

        public virtual void paintNotVisited(Graphics graphics, BasicGeographicMap geographicMapInterface)
        {
        {
            this.myFontProcessor.process(graphics);
            graphics.setColor(this.RED);
            BasicArrayList localVisitedList = this.visitedList;
            int32 size = localVisitedList.size();
            GeographicMapCellPosition geographicMapCellPosition = null;
            Object isCellVisitedBoolean = null;
            for (int32 index = size; (--index) >= 0; )
            {
                geographicMapCellPosition = ((GeographicMapCellPosition)(Object)(this.list.get(index)));
                isCellVisitedBoolean = ((Object)(localVisitedList.get(index)));
                if (!(JR.booleanValue(isCellVisitedBoolean)))
                {
                    this.paintNotVisitedRelativeToPoint(graphics, geographicMapInterface.getAllBinaryTiledLayer(), geographicMapCellPosition.getPoint());
                }
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, "paintNotVisited", e);
        }
        }
    

        public virtual void init()
        {
        this.list.clear();
        this.visitedList.clear();
        this.totalVisited = 0;
        }
    }
}

