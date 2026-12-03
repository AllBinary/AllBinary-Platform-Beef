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

    public class StaticPathGenerator : PathGeneratorInterface
    {
        public LogUtil logUtil;
        public BasicArrayListUtil basicArrayListUtil;

        public void jfields_StaticPathGenerator()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_StaticPathGenerator();
        PreLogUtil.put("Using Static Path Finding", this, CommonStrings.getInstance().CONSTRUCTOR);
        }
    

        public virtual void init(Object geographicMapInterface, int32 totalPaths)
        {
        }
    

        public BasicArrayList getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory, BasicArrayList pathList)
        {
        BasicArrayList list = new BasicArrayListD();
        int32 size = pathList.size();
        CellPosition basicGeographicMapCellPosition = null;
        GeographicMapCellPosition geographicMapCellPosition = null;
        for (int32 index = 0; index < size; index++)
        {
            basicGeographicMapCellPosition = ((CellPosition)(Object)(pathList.get(index)));
            geographicMapCellPosition = geographicMapCellPositionFactory.getAt(basicGeographicMapCellPosition.getColumn(), basicGeographicMapCellPosition.getRow());
            list.add(geographicMapCellPosition);
        }
        return list;
        }
    

        public virtual BasicArrayList createList(BasicGeographicMap geographicMapInterface, GeographicMapCellHistory geographicMapCellHistory, PathFindingInfo pathFindingInfo, int32 totalPaths)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        {
            PathCacheFactory pathCacheFactory = PathCacheFactory.getInstance();
            Object mapIdInteger = geographicMapInterface.getAllBinaryTiledLayer().getDataId();
            BasicArrayList list = pathCacheFactory.getOrCreate(mapIdInteger);
            if (JR.same(list, this.basicArrayListUtil.getImmutableInstance()))
            {
                list = new BasicArrayListD();
                SmallIntegerSingletonFactory smallIntegerSingletonFactory = SmallIntegerSingletonFactory.getInstance();
                BasicGeographicMapCellPositionFactory geographicMapCellPositionFactory = geographicMapInterface.getGeographicMapCellPositionFactory();
                int32 id = PathData.getInstance().OFFSET + JR.intValue(mapIdInteger);
                BasicArrayList basicList = pathCacheFactory.getOrCreate(smallIntegerSingletonFactory.getAt(id));
                int32 size = basicList.size();
                BasicArrayList pathList = null;
                for (int32 index = 0; index < size; index++)
                {
                    pathList = this.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList(geographicMapCellPositionFactory, ((BasicArrayList)(Object)(basicList.get(index))));
                    list.add(pathList);
                }
                pathCacheFactory.add(mapIdInteger, list);
                pathCacheFactory.remove(smallIntegerSingletonFactory.getAt(id));
            }
            this.logUtil.putF(JR.toString(new StringMaker().append_("Using Cached Path(s): ").append_(StringUtil.getInstance().toString(list))), this, commonStrings.GET_INSTANCE);
            return list;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            return new BasicArrayListD();
        }
        }
    }
}

