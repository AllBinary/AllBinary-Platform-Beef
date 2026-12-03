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

    public class CollidableDestroyableDamageableLayer : CollidableCompositeLayer, DestroyableInterface, DamageableInterface, PickupCompositeInterface, SpecialGameInputInterface
    {
        public Group[] groupInterface;
        public bool readyForExplosion;
        public int32 initWidth;
        public int32 initHeight;
        public int32 initX;
        public int32 initY;
        public int32 initZ;
        public PartInterface[] partInterfaceArrayP;
        public PickupBehavior pickupBehavior;
        public AllBinaryGameLayerManager allBinaryGameLayerManagerP;
        public bool isDraggable;
        public bool isDragged;
        public bool isDropped;
        public static Object NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER;
        public const String READYFOREXPLOSION = "ReadyForExplosion: ";

        static this()
        {
            CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_CollidableDestroyableDamageableLayer()
        {
            this.partInterfaceArrayP = PartInterfaceUtil.getZeroArray();
            this.allBinaryGameLayerManagerP = AllBinaryGameLayerManager.getNullInstance();
            this.isDraggable = false;
            this.isDragged = false;
            this.isDropped = false;
        }
    

        public static CollidableDestroyableDamageableLayer getNullInstance()
        {
        if (JR.same(CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER, NullUtil.getInstance().NULL_OBJECT))
        {
            CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER = new CollidableDestroyableDamageableLayer(BasicGroupFactory.getInstance().NONE_ARRAY, StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPositionBase.NULL_VIEW_POSITION);
        }
        return ((CollidableDestroyableDamageableLayer)(Object)(CollidableDestroyableDamageableLayer.NULL_COLLIDABLE_DESTROYABLE_DAMAGE_LAYER));
        }
    

        public this(Group[] groupInterface, String name, Rectangle layerInfo, ViewPositionBase viewPosition) : base(name, layerInfo, viewPosition, CollidableNeverCollideBehaviorFactory.getInstance())
        {
            this.jfields_CollidableDestroyableDamageableLayer();
        
        this.initWidth = layerInfo.getWidth();
        this.initHeight = layerInfo.getHeight();
        this.groupInterface = groupInterface;
        this.pickupBehavior = PickupBehavior.getNullInstance();
        }
    

        public virtual void initPosition()
        {
        this.setPosition(this.initX, this.initY, this.initZ);
        }
    

        public virtual void initPositionXYZ(int32 x, int32 y, int32 z)
        {
        this.initX = x;
        this.initY = y;
        this.initZ = z;
        }
    

        public override void paint(Graphics graphics)
        {
        base.paint(graphics);
        }
    

        public virtual void damage(int32 damage, int32 damageType)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual int32 getDamage(int32 damageType)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public virtual bool isDestroyed()
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return default; }
        }
    

        public override Group[] getGroupInterface()
        {
        return this.groupInterface;
        }
    

        public virtual void setGroupInterface(Group[] teamInterface)
        {
        this.groupInterface = teamInterface;
        }
    

        public virtual void setAllBinaryGameLayerManager(AllBinaryGameLayerManager allBinaryGameLayerManager)
        {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
        if (this.allBinaryGameLayerManagerP == null)
        {
            { JR.Throw(new JRuntimeException()); return; }
        }
        }
    

        public bool isReadyForExplosion()
        {
        return this.readyForExplosion;
        }
    

        public void setReadyForExplosion(bool isReadyForExplosion)
        {
        this.readyForExplosion = isReadyForExplosion;
        }
    

        public virtual int32 getInitWidth()
        {
        return this.initWidth;
        }
    

        public virtual int32 getInitHeight()
        {
        return this.initHeight;
        }
    

        public virtual int32 getInitX()
        {
        return this.initX;
        }
    

        public virtual int32 getInitY()
        {
        return this.initY;
        }
    

        public virtual void up()
        {
        }
    

        public virtual void down()
        {
        }
    

        public virtual void right()
        {
        }
    

        public virtual void left()
        {
        }
    

        public virtual void strafeLeft()
        {
        }
    

        public virtual void strafeRight()
        {
        }
    

        public virtual void fire(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
        {
        }
    

        public virtual void special1(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
        {
        }
    

        public virtual void special2(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
        {
        }
    

        public virtual void special3(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
        {
        }
    

        public virtual void special4(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
        {
        }
    

        public virtual void special5(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent)
        {
        }
    

        public virtual void upAnalog(int32 yAnalogValue)
        {
        }
    

        public virtual void downAnalog(int32 yAnalogValue)
        {
        }
    

        public virtual void rightAnalog(int32 xAnalogValue)
        {
        }
    

        public virtual void leftAnalog(int32 xAnalogValue)
        {
        }
    

        public virtual void rightTrigger(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent, int32 xAnalogValue)
        {
        }
    

        public virtual void leftTrigger(AllBinaryLayerManager layerManager, GameKeyEvent gameKeyEvent, int32 xAnalogValue)
        {
        }
    

        public virtual void onDestroyed(DestroyedEvent destroyedEvent)
        {
        }
    

        public virtual PickupBehavior getPickupBehavior()
        {
        return this.pickupBehavior;
        }
    

        public virtual void setPickupBehavior(PickupBehavior pickupBehavior)
        {
        this.pickupBehavior = pickupBehavior;
        }
    

        public virtual void addPart(PickedUpLayerInterfaceFactoryInterface pickedUpLayerInterfaceFactoryInterface)
        {
        }
    

        public virtual void setPartInterfaceArray(PartInterface[] partInterfaceArray)
        {
        this.partInterfaceArrayP = partInterfaceArray;
        }
    

        public virtual PartInterface[] getPartInterfaceArray()
        {
        return this.partInterfaceArrayP;
        }
    

        public override void toStringAppend(StringMaker stringBuffer)
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        PositionStrings positionStrings = PositionStrings.getInstance();
        base.toStringAppend(stringBuffer);
        stringBuffer.append_(commonSeps.NEW_LINE);
        Group[] groupInterfaceArray = this.getGroupInterface();
        int32 size = ((int32)groupInterfaceArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            stringBuffer.append_(JR.toString(groupInterfaceArray[index]));
            stringBuffer.append_(commonSeps.COMMA);
        }
        PickupBehavior pickupBehavior = this.getPickupBehavior();
        if (pickupBehavior != null)
        {
            stringBuffer.append_(commonSeps.NEW_LINE);
            stringBuffer.append_(JR.toString(pickupBehavior));
        }
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_(CollidableDestroyableDamageableLayer.READYFOREXPLOSION);
        stringBuffer.appendboolean(this.readyForExplosion);
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_(this.commonStrings.INIT);
        stringBuffer.append_(commonSeps.SPACE);
        stringBuffer.append_(positionStrings.X_LABEL);
        stringBuffer.appendint(this.initX);
        stringBuffer.append_(positionStrings.Y_LABEL);
        stringBuffer.appendint(this.initX);
        stringBuffer.append_(positionStrings.Z_LABEL);
        stringBuffer.appendint(this.initZ);
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        this.toStringAppend(stringBuffer);
        return JR.toString(stringBuffer);
        }
    }
}

