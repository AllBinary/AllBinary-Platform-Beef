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

    public class BasicWeaponPart : PartInterface, SalvoInterface
    {
        public Animation animationInterface;
        public AllBinaryLayer ownerLayerInterface;
        public WeaponProperties weaponProperties;
        public ScoreableInterface scoreableInterface;
        public RelativeRelationship relativeRelationship;
        public static BasicWeaponPart NULL_BASIC_WEAPON_PART;

        static this()
        {
            BasicWeaponPart.NULL_BASIC_WEAPON_PART = BasicWeaponPart.createBasicWeaponPart(NullAnimationFactory.getFactoryInstance().getInstance(0));
        }

        public void jfields_BasicWeaponPart()
        {
            this.animationInterface = NullAnimationFactory.getFactoryInstance().getInstance(0);
            this.ownerLayerInterface = AllBinaryLayer.NULL_ALLBINARY_LAYER;
            this.weaponProperties = WeaponProperties.NULL_WEAPON_PROPERTIES;
            this.scoreableInterface = NoScoreable.getInstance();
            this.relativeRelationship = RelativeRelationship.NULL_RELATIVE_RELATIONSHIP;
        }
    

        public static BasicWeaponPart createBasicWeaponPart(Animation animationInterface)
        {
        return new BasicWeaponPart(animationInterface, AllBinaryLayer.NULL_ALLBINARY_LAYER, WeaponProperties.NULL_WEAPON_PROPERTIES, NoScoreable.getInstance(), RelativeRelationship.NULL_RELATIVE_RELATIONSHIP);
        }
    

        public this(Animation animationInterface, AllBinaryLayer sourceLayerInterface, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface, RelativeRelationship relativeRelationship)
        {
            this.jfields_BasicWeaponPart();
        this.init(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        this.setAnimationInterface(animationInterface);
        }
    

        public virtual void init(AllBinaryLayer sourceLayerInterface, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface, RelativeRelationship relativeRelationship)
        {
        this.setOwnerLayerInterface(sourceLayerInterface);
        this.setWeaponProperties(weaponProperties);
        this.scoreableInterface = scoreableInterface;
        this.relativeRelationship = relativeRelationship;
        }
    

        public virtual void process(AllBinaryLayerManager allbinaryLayerManager, int16 angle, int16 otherAngle)
        {
        this.processScore(allbinaryLayerManager, angle, otherAngle, this.getWeaponProperties(), this.scoreableInterface);
        }
    

        public virtual void processScore(AllBinaryLayerManager allbinaryLayerManager, int16 angle, int16 otherAngle, WeaponProperties weaponProperties, ScoreableInterface scoreableInterface)
        {
        { JR.Throw(new JException(CommonStrings.getInstance().NOT_IMPLEMENTED)); return; }
        }
    

        public virtual AllBinaryLayer getOwnerLayerInterface()
        {
        return this.ownerLayerInterface;
        }
    

        public virtual void setOwnerLayerInterface(AllBinaryLayer ownerLayerInterface)
        {
        this.ownerLayerInterface = ownerLayerInterface;
        }
    

        public virtual Animation getAnimationInterface()
        {
        return this.animationInterface;
        }
    

        public virtual void setAnimationInterface(Animation animationInterface)
        {
        this.animationInterface = animationInterface;
        }
    

        public virtual void paint(Graphics graphics)
        {
        ViewPositionBase viewPosition = this.getOwnerLayerInterface().getViewPosition();
        int32 viewX = viewPosition.getX();
        int32 viewY = viewPosition.getY();
        this.animationInterface.paintXY(graphics, viewX, viewY);
        }
    

        public virtual void paintThreed(Graphics graphics)
        {
        }
    

        public virtual WeaponProperties getWeaponProperties()
        {
        return this.weaponProperties;
        }
    

        public virtual void setWeaponProperties(WeaponProperties weaponProperties)
        {
        this.weaponProperties = weaponProperties;
        }
    }
}

