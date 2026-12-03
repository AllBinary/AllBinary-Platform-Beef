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

    public class FeaturedAnimationInterfaceFactoryInterfaceFactory : FeaturedResourceFactory
    {
        public static FeaturedAnimationInterfaceFactoryInterfaceFactory INSTANCE;

        static this()
        {
            FeaturedAnimationInterfaceFactoryInterfaceFactory.INSTANCE = new FeaturedAnimationInterfaceFactoryInterfaceFactory();
        }
    

        public this()
        {
        }
    

        public static FeaturedAnimationInterfaceFactoryInterfaceFactory getInstance()
        {
        return FeaturedAnimationInterfaceFactoryInterfaceFactory.INSTANCE;
        }
    

        public virtual Rectangle getRectangle(String resource)
        {
        return this.getRectangleXY(resource, 0, 0);
        }
    

        public virtual Rectangle getRectangleXY(String resource, int32 x, int32 y)
        {
        PointFactory pointFactory = PointFactory.getInstance();
        BasicArrayList list = this.getList();
        int32 scale = GameConfigurationCentral.getInstance().SCALE.getValue().intValue();
        int32 size = this.getList().size();
        for (int32 index = 0; index < size; index++)
        {
            FeatureResourceAnimationInterfaceFactoryInterface featureInterface = ((FeatureResourceAnimationInterfaceFactoryInterface)(Object)(list.objectArray[index]));
            if (featureInterface.isFeature())
            {
                Rectangle rectangle = featureInterface.getRectangle(resource);
                if (!JR.same(rectangle, RectangleFactory.SINGLETON))
                {
                    return new Rectangle(pointFactory.createXY(x, y), ((rectangle.getWidth() * scale) >> 1), ((rectangle.getHeight() * scale) >> 1));
                }
            }
        }
        { JR.Throw(new JException(JR.toString(new StringMaker().append_("No rectangle available for current feature selection or Resource: ").append_(resource)))); return default; }
        }
    

        public virtual ProceduralAnimationInterfaceFactoryInterface getProcedural(String resource)
        {
        return ((ProceduralAnimationInterfaceFactoryInterface)(Object)(this.getBasicAnimationInterfaceFactoryInstance(resource)));
        }
    

        public virtual AnimationInterfaceFactoryInterface get(String resource)
        {
        return ((AnimationInterfaceFactoryInterface)(Object)(this.getBasicAnimationInterfaceFactoryInstance(resource)));
        }
    

        public BasicAnimationInterfaceFactoryInterface getBasicAnimationInterfaceFactoryInstance(String resource)
        {
        BasicArrayList list = this.getList();
        BasicArrayList resourceTypeAvailableList = new BasicArrayListD();
        int32 size = this.getList().size();
        FeatureResourceAnimationInterfaceFactoryInterface featureInterface = null;
        BasicAnimationInterfaceFactoryInterface animationInterfaceFactoryInterface = null;
        for (int32 index = 0; index < size; index++)
        {
            featureInterface = ((FeatureResourceAnimationInterfaceFactoryInterface)(Object)(list.objectArray[index]));
            if (featureInterface.isFeature())
            {
                resourceTypeAvailableList.add(featureInterface);
                animationInterfaceFactoryInterface = featureInterface.getBasicAnimationInterfaceFactoryInstance(resource);
                if (!JR.same(animationInterfaceFactoryInterface, NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY))
                {
                    return animationInterfaceFactoryInterface;
                }
            }
        }
        if (resourceTypeAvailableList.size() > 0)
        {
            String NO_ANIMATION_AVAILABLE_FROM = "No animation available from: ";
            String FOR_FACTORIES = " factories: ";
            String FOR_RESOURCE = " for Resource: ";
            String HAS_KEY = " has: ";
            String RESOURCES_LABEL = " resources ";
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(NO_ANIMATION_AVAILABLE_FROM);
            stringBuffer.appendint(resourceTypeAvailableList.size());
            stringBuffer.append_(CommonSeps.getInstance().FORWARD_SLASH);
            stringBuffer.appendint(size);
            stringBuffer.append_(FOR_FACTORIES);
            int32 size2 = resourceTypeAvailableList.size();
            for (int32 index = 0; index < size2; index++)
            {
                stringBuffer.append_(JR.toString(resourceTypeAvailableList.get(index)));
                stringBuffer.append_(CommonSeps.getInstance().COMMA_SEP);
            }
            stringBuffer.append_(FOR_RESOURCE);
            stringBuffer.append_(resource);
            for (int32 index = 0; index < size; index++)
            {
                stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
                featureInterface = ((FeatureResourceAnimationInterfaceFactoryInterface)(Object)(list.objectArray[index]));
                if (featureInterface.isFeature())
                {
                    stringBuffer.append_(StringUtil.getInstance().toString(featureInterface));
                    stringBuffer.append_(HAS_KEY);
                    stringBuffer.appendint(featureInterface.getHashtable().size());
                    stringBuffer.append_(RESOURCES_LABEL);
                }
            }
            { JR.Throw(new JException(JR.toString(stringBuffer))); return default; }
        }
        else
        {
            StringMaker stringBuffer = new StringMaker();
            for (int32 index = 0; index < size; index++)
            {
                featureInterface = ((FeatureResourceAnimationInterfaceFactoryInterface)(Object)(list.objectArray[index]));
                stringBuffer.append_(JR.toString(featureInterface));
                stringBuffer.append_(CommonSeps.getInstance().SPACE);
            }
            String result = JR.toString(stringBuffer);
            stringBuffer.delete_(0, stringBuffer.length());
            { JR.Throw(new JException(JR.toString(stringBuffer.append_("No feature resource type available for Resource: ").append_(resource).append_(" Resource Factories Available: ").append_(result)))); return default; }
        }
        }
    }
}

