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

    public class HitPointGameObject : MeteredGameObject, HitPointGameObjectInterface
    {
        public bool damaged;
        public bool closeDeath;
        public String HP_LABEL;
        public String IS_DAMAGED_LABEL;
        public String IS_CLOSE_DEATH_LABEL;

        public void jfields_HitPointGameObject()
        {
            this.damaged = false;
            this.closeDeath = false;
            this.HP_LABEL = "HP: ";
            this.IS_DAMAGED_LABEL = "isDamaged: ";
            this.IS_CLOSE_DEATH_LABEL = "isCloseDeath: ";
        }
    

        public this(BufferedImage[] bufferedImage, Object minX, Object maxX, Object y) : base(bufferedImage, minX, maxX, y)
        {
            this.jfields_HitPointGameObject();
        
        if (this.getRatios()[((int32)bufferedImage.Count) - 1].doubleValue() < 1.0f)
        {
            this.setDamaged(true);
        }
        else
        {
            this.setDamaged(false);
        }
        if (this.getRatios()[((int32)bufferedImage.Count) - 1].doubleValue() > 0.25f)
        {
            this.closeDeath = false;
        }
        else
        {
            this.closeDeath = true;
        }
        }
    

        public virtual bool isMoreThan(float aFloat)
        {
        if (this.getRatios()[((int32)this.getRatios().Count) - 1].doubleValue() > aFloat)
        {
            return true;
        }
        else
        {
            return false;
        }
        }
    

        public virtual bool isCloseDeath()
        {
        return this.closeDeath;
        }
    

        public virtual void setCloseDeath(bool closeDeath)
        {
        this.closeDeath = closeDeath;
        }
    

        public virtual bool isDamaged()
        {
        return this.damaged;
        }
    

        public virtual void setDamaged(bool damaged)
        {
        this.damaged = damaged;
        }
    

        public override String toString()
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.HP_LABEL);
        stringBuffer.append_(base.toString());
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_(this.IS_DAMAGED_LABEL);
        stringBuffer.appendboolean(this.isDamaged());
        stringBuffer.append_(commonSeps.NEW_LINE);
        stringBuffer.append_(this.IS_CLOSE_DEATH_LABEL);
        stringBuffer.appendboolean(this.isCloseDeath());
        return JR.toString(stringBuffer);
        }
    }
}

