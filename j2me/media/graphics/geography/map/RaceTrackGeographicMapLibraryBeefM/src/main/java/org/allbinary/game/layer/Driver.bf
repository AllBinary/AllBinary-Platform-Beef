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

    public class Driver
    {
        public Object turnSpeed;
        public Object trackPathSelectionSkill;
        public Aggression aggression;
        public static Driver NULL_DRIVER;

        static this()
        {
            Driver.NULL_DRIVER = new Driver(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), new Aggression(SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0), SmallIntegerSingletonFactory.getInstance().getAt(0)));
        }

        public void jfields_Driver()
        {
            this.turnSpeed = SmallIntegerSingletonFactory.getInstance().getAt(0);
            this.trackPathSelectionSkill = SmallIntegerSingletonFactory.getInstance().getAt(0);
        }
    

        public this(Object turnSpeed, Object trackPathSelectionSkill, Aggression aggression)
        {
            this.jfields_Driver();
        this.setTurnSpeed(turnSpeed);
        this.setTrackPathSelectionSkill(trackPathSelectionSkill);
        this.aggression = aggression;
        }
    

        public virtual Object getTurnSpeed()
        {
        return this.turnSpeed;
        }
    

        public virtual void setTurnSpeed(Object turnSpeed)
        {
        this.turnSpeed = turnSpeed;
        }
    

        public virtual Object getTrackPathSelectionSkill()
        {
        return this.trackPathSelectionSkill;
        }
    

        public virtual void setTrackPathSelectionSkill(Object trackPathSelectionSkill)
        {
        this.trackPathSelectionSkill = trackPathSelectionSkill;
        }
    

        public virtual Aggression getAggression()
        {
        return this.aggression;
        }
    

        public virtual void setAggression(Aggression aggression)
        {
        this.aggression = aggression;
        }
    }
}

