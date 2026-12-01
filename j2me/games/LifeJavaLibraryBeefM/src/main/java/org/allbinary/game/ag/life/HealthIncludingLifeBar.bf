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

    public class HealthIncludingLifeBar : Paintable, HealthListenerInterface
    {
        public HealthBarAnimation animationInterface;
        public Life life;
        public HealthInterface healthInterface;
        public AllBinaryLayer allbinaryLayer;
    

        public static HealthIncludingLifeBar createHealthIncludingLifeBar(AllBinaryLayer layerInterface, Life life, Health healthInterface, int32 location, int32 direction)
        {
        return new HealthIncludingLifeBar(layerInterface, life, healthInterface, new HealthBarTwodAnimation(layerInterface, location), direction);
        }
    

        public this(AllBinaryLayer layerInterface, Life life, Health healthInterface, HealthBarAnimation animationInterface, int32 direction)
        {
        this.allbinaryLayer = layerInterface;
        this.animationInterface = animationInterface;
        this.life = life;
        this.healthInterface = healthInterface;
        this.healthInterface.addListener(this);
        this.onHealthChange();
        }
    

        public virtual void onHealthChange()
        {
        this.animationInterface.onHealthChange(((this.healthInterface.getHealth() + (this.healthInterface.getMaxHealth() * this.life.get())) * this.allbinaryLayer.getWidth()) / (this.healthInterface.getMaxHealth() + (this.healthInterface.getMaxHealth() * this.life.getStartLives())));
        }
    

        public override void paint(Graphics graphics)
        {
        this.animationInterface.paintXY(graphics, 0, 0);
        }
    

        public override void paintThreed(Graphics graphics)
        {
        this.animationInterface.paintThreedXYZ(graphics, 0, 0, 0);
        }
    }
}

