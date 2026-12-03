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

    public class BaseResourceAnimationInterfaceFactoryInterfaceFactory : FeatureResourceAnimationInterfaceFactoryInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public ABHashtable hashtable;
        public ABHashtable rectangleHashtable;
        public ABHashtable rectangleArrayOfArraysHashtable;
        public String name;
        public bool initialized;

        public void jfields_BaseResourceAnimationInterfaceFactoryInterfaceFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
        }
    

        public this(String name, ABHashtable hashtable, ABHashtable rectangleHashtable, ABHashtable rectangleArrayHashtable)
        {
            this.jfields_BaseResourceAnimationInterfaceFactoryInterfaceFactory();
        this.hashtable = hashtable;
        this.rectangleHashtable = rectangleHashtable;
        this.rectangleArrayOfArraysHashtable = rectangleArrayHashtable;
        this.name = name;
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public virtual void init(int32 level)
        {
        CommonStrings commonStrings = CommonStrings.getInstance();
        this.logUtil.putF(JR.toString(new StringMaker().append_("Available List of Animations: ").append_(JR.toString(this.hashtable))), this, commonStrings.INIT);
        this.setInitialized(true);
        }
    

        public virtual void initImageCache(ImageCache imageCache, int32 level)
        {
        }
    

        public virtual void add(String resource, BasicAnimationInterfaceFactoryInterface animationInterfaceFactoryInterface)
        {
        if (this.hashtable.containsKey(((Object)(resource))))
        {
            { JR.Throw(new JException(JR.toString(new StringMaker().append_("Resource Already Created: ").append_(resource)))); return; }
        }
        this.hashtable.put(resource, animationInterfaceFactoryInterface);
        }
    

        public virtual BasicAnimationInterfaceFactoryInterface getBasicAnimationInterfaceFactoryInstance(String resource)
        {
        Object basicAnimationInterfaceFactoryInterfaceCanBeNull = this.hashtable.get(resource);
        if (basicAnimationInterfaceFactoryInterfaceCanBeNull == null)
        {
            return NullAnimationFactory.NULL_NOT_FOR_USE_ANIMATION_FACTORY;
        }
        return ((BasicAnimationInterfaceFactoryInterface)(Object)(basicAnimationInterfaceFactoryInterfaceCanBeNull));
        }
    

        public virtual Rectangle getRectangle(String resource)
        {
        Object rectangleCanBeNull = this.rectangleHashtable.get(resource);
        if (rectangleCanBeNull == null)
        {
            return RectangleFactory.SINGLETON;
        }
        return ((Rectangle)(Object)(rectangleCanBeNull));
        }
    

        public virtual void addRectangle(String resource, Rectangle rectangle)
        {
        this.rectangleHashtable.put(resource, rectangle);
        }
    

        public virtual Rectangle[][] getRectangleArrayOfArrays(String resource)
        {
        Object valueCanBeNull = this.rectangleArrayOfArraysHashtable.get(resource);
        if (valueCanBeNull != null)
        {
            Rectangle[][] rectangleArrayOfArrays = ((Rectangle[][])(Object)(valueCanBeNull));
            return rectangleArrayOfArrays;
        }
        else
        {
            return RectangleFactory.ARRAY_OF_ARRAYS;
        }
        }
    

        public virtual void addRectangleArrayOfArrays(String resource, Rectangle[][] rectangleArrayOfArrays)
        {
        this.rectangleArrayOfArraysHashtable.put(resource, rectangleArrayOfArrays);
        }
    

        public virtual bool isFeature()
        {
        return false;
        }
    

        public virtual bool isLoadingLevel(int32 level)
        {
        ResourceLoadingLevelFactory resourceLoadingLevelFactory = ResourceLoadingLevelFactory.getInstance();
        if (level == resourceLoadingLevelFactory.LOAD_ALL.getLevel())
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
        return JR.toString(new StringMaker().append_(JR.getClass(this)).append_(CommonSeps.getInstance().SEMICOLON).append_(CommonSeps.getInstance().SPACE).append_(this.name));
        }
    

        public virtual ABHashtable getHashtable()
        {
        return this.hashtable;
        }
    

        public virtual ABHashtable getRectangleHashtable()
        {
        return this.rectangleHashtable;
        }
    

        public virtual ABHashtable getRectangleArrayOfArraysHashtable()
        {
        return this.rectangleArrayOfArraysHashtable;
        }
    

        public virtual void setInitialized(bool initialized)
        {
        this.initialized = initialized;
        }
    

        public virtual bool isInitialized()
        {
        return this.initialized;
        }
    }
}

