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

    public class CollidableCompositeLayer : AllBinaryGameLayer, CollidableInterfaceCompositeInterface
    {
        public CollidableBaseBehavior collidableInferface;
        public static Object NULL_COLLIDABLE_COMPOSITE_LAYER;

        static this()
        {
            CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_CollidableCompositeLayer()
        {
            this.collidableInferface = CollidableNeverCollideBehaviorFactory.getInstance().createBehavior();
        }
    

        public static CollidableCompositeLayer getNullInstance()
        {
        if (JR.same(CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER, NullUtil.getInstance().NULL_OBJECT))
        {
            CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER = new CollidableCompositeLayer(StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPositionBase.NULL_VIEW_POSITION, CollidableNeverCollideBehaviorFactory.getInstance());
        }
        return ((CollidableCompositeLayer)(Object)(CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER));
        }
    

        public this(String name, Rectangle layerInfo, ViewPositionBase viewPosition, CollidableBaseBehaviorFactory collidableBaseBehaviorFactory) : base(name, layerInfo, viewPosition)
        {
            this.jfields_CollidableCompositeLayer();
        
        if (!JR.same(collidableBaseBehaviorFactory, CollidableNeverCollideBehaviorFactory.getInstance()))
        {
            this.setCollidableInferface(collidableBaseBehaviorFactory.createBehavior());
        }
        }
    

        public virtual ArtificialIntelligenceInterface getArtificialIntelligenceInterface()
        {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
        return ArtificialIntelligence.getInstance();
        }
    

        public virtual CollidableBaseBehavior getCollidableInferface()
        {
        return this.collidableInferface;
        }
    

        public virtual void setCollidableInferface(CollidableBaseBehavior collidableInferface)
        {
        this.collidableInferface = collidableInferface;
        }
    

        public override bool implmentsCollidableInterface()
        {
        return true;
        }
    

        public override void toStringAppend(StringMaker stringBuffer)
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        base.toStringAppend(stringBuffer);
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_(JR.toString(this.getCollidableInferface()));
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        this.toStringAppend(stringBuffer);
        return JR.toString(stringBuffer);
        }
    }
}

