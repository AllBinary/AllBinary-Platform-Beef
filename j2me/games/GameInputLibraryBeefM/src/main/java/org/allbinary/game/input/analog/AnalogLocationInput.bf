// Generated Code Do Not Modify
namespace AllBinary
{

    public class AnalogLocationInput
    {
        public int32 playerId;
        public CustomGPoint customGPoint;
        public int32 rz;
        public int32 rightTrigger;
        public int32 leftTrigger;
        public static AnalogLocationInput NULL_ANALOG_LOCATION_INPUT;

        static this()
        {
            AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT = new AnalogLocationInput(-1);
        }
    

        public this(int32 playerId)
        {
        this.playerId = playerId;
        this.customGPoint = new CustomGPoint(0, 0, 0);
        }
    

        public virtual int32 getPlayerId()
        {
        return this.playerId;
        }
    

        public virtual CustomGPoint getCustomGPoint()
        {
        return this.customGPoint;
        }
    

        public virtual int32 getRz()
        {
        return this.rz;
        }
    

        public virtual void setRz(int32 rz)
        {
        this.rz = rz;
        }
    

        public virtual int32 getRightTrigger()
        {
        return this.rightTrigger;
        }
    

        public virtual void setRightTrigger(int32 rightTrigger)
        {
        this.rightTrigger = rightTrigger;
        }
    

        public virtual int32 getLeftTrigger()
        {
        return this.leftTrigger;
        }
    

        public virtual void setLeftTrigger(int32 leftTrigger)
        {
        this.leftTrigger = leftTrigger;
        }
    }
}

