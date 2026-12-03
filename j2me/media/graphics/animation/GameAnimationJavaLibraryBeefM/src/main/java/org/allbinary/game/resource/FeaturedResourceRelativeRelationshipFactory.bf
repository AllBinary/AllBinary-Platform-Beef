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

    public class FeaturedResourceRelativeRelationshipFactory : FeaturedResourceFactory
    {
        public BasicArrayListUtil basicArrayListUtil;
        public static FeaturedResourceRelativeRelationshipFactory INSTANCE;

        static this()
        {
            FeaturedResourceRelativeRelationshipFactory.INSTANCE = new FeaturedResourceRelativeRelationshipFactory();
        }

        public void jfields_FeaturedResourceRelativeRelationshipFactory()
        {
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_FeaturedResourceRelativeRelationshipFactory();
        }
    

        public static FeaturedResourceRelativeRelationshipFactory getInstance()
        {
        return FeaturedResourceRelativeRelationshipFactory.INSTANCE;
        }
    

        public virtual BasicArrayList getRelativeRelationshipList(String resource, AllBinaryLayer layer)
        {
        BasicArrayList featureReleaseList = this.getList();
        int32 size = this.getList().size();
        for (int32 index = 0; index < size; index++)
        {
            ResourceRelativeRelationshipFactoryInterface featureInterface = ((ResourceRelativeRelationshipFactoryInterface)(Object)(featureReleaseList.objectArray[index]));
            if (featureInterface.isFeature())
            {
                BasicArrayList list = featureInterface.getResourceRelativeRelationshipList(resource);
                if (!JR.same(list, this.basicArrayListUtil.getImmutableInstance()))
                {
                    return this.duplicate(list, layer);
                }
            }
        }
        { JR.Throw(new JException(JR.toString(new StringMaker().append_("Not available for current feature selection or Resource: ").append_(resource)))); return default; }
        }
    

        public BasicArrayList duplicate(BasicArrayList list, AllBinaryLayer layer)
        {
        PointFactory pointFactory = PointFactory.getInstance();
        BasicArrayList newList = new BasicArrayListD();
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            RelativeRelationship relativeRelationship = ((RelativeRelationship)(Object)(list.objectArray[index]));
            newList.add(new RelativeLayerRelationship(layer, pointFactory.createXY(relativeRelationship.getX(), relativeRelationship.getY()), BasicArrayListUtil.getInstance().getImmutableInstance()));
        }
        return newList;
        }
    }
}

