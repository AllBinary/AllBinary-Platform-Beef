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

    public class ImageHealthGraphic : HealthGraphic
    {
        public Image[] image;
    

        public this(AnimationInterface animationInterface, HealthInterface healthInterface, int32 location, int32 direction) : base(animationInterface, healthInterface, location, direction)
        {
        
        this.image = new Image[this.healthInterface.getMaxHealth()];
        ImageCacheFactory imageCacheFactory = ImageCacheFactory.getInstance();
        for (int32 numOfHealth = 0; numOfHealth <= this.max; numOfHealth++)
        {
            this.image[numOfHealth] = imageCacheFactory.get(this, numOfHealth + (1 * 10), 10);
        }
        for (int32 numOfHealth = 0; numOfHealth <= this.max; numOfHealth++)
        {
            for (int32 index = 0; index < numOfHealth; index++)
            {
                this.animationInterface.paint(this.image[numOfHealth].getGraphics(), numOfHealth * 10, 0);
            }
        }
        }
    

        public virtual void paint(Graphics graphics)
        {
        graphics.drawImage(this.image[this.max], this.x, this.y, Anchor.TOP_LEFT);
        }
    }
}

