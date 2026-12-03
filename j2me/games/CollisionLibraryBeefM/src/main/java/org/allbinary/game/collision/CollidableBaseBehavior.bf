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

    public class CollidableBaseBehavior : CollidableInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public LayerCollisionUtil layerCollisionUtil;
        public bool collidable;

        public void jfields_CollidableBaseBehavior()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.layerCollisionUtil = LayerCollisionUtil.getInstance();
            this.collidable = true;
        }
    

        public this(bool collidable)
        {
            this.jfields_CollidableBaseBehavior();
        this.collidable = collidable;
        }
    

        public virtual void update()
        {
        }
    

        public virtual String getName()
        {
        return JR.getClass(this);
        }
    

        public virtual void setCollidable(bool collidable)
        {
        this.collidable = collidable;
        }
    

        public virtual bool isCollidable(CollidableCompositeLayer ownerLayer)
        {
        return this.collidable;
        }
    

        public virtual void collide(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer allbinaryCollidableLayer)
        {
        { JR.Throw(new JException(JR.toString(new StringMaker().append_(this.commonStrings.NOT_IMPLEMENTED).append_(CommonLabels.getInstance().COLON_SEP).append_(JR.getClass(this))))); return; }
        }
    

        public virtual bool isCollision(CollidableCompositeLayer ownerLayer, CollidableCompositeLayer collisionLayer)
        {
        return this.layerCollisionUtil.isCollision(ownerLayer, collisionLayer);
        }
    

        public virtual bool isCollisionInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
        {
        return this.layerCollisionUtil.isCollision(ownerLayer, ((AllBinaryLayer)(Object)(collidableInterfaceCompositeInterface)));
        }
    

        public virtual void collideInterface(CollidableCompositeLayer ownerLayer, CollidableInterfaceCompositeInterface collidableInterfaceCompositeInterface)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual void paint(CollidableCompositeLayer ownerLayer, Graphics graphics)
        {
        }
    

        public virtual CollisionType getCollisionTypeWith(AllBinaryLayer layerInterface)
        {
        return CollisionTypeFactory.getInstance().NONE;
        }
    }
}

