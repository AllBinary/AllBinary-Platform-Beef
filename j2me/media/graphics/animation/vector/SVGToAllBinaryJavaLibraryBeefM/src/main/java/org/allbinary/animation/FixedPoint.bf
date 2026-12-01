// Generated Code Do Not Modify
namespace AllBinary
{

    public class FixedPoint
    {
        public int32 ONE;
        public static FixedPoint instance;

        static this()
        {
            FixedPoint.instance = new FixedPoint();
        }

        public this()
        {
            this.jfields_FixedPoint();
        }

        public void jfields_FixedPoint()
        {
            this.ONE = ((int32)((uint32)1 << 16));
        }
    

        public static FixedPoint getInstance()
        {
        return FixedPoint.instance;
        }
    

        public virtual int32 toFixed(double val)
        {
        return JR.d2i((val * 65536.0));
        }
    

        public virtual int32 toFixed(float val)
        {
        return JR.d2i((val * 65536.0f));
        }
    

        public virtual int32 mul(int32 a, int32 b)
        {
        return ((int32)((((((int64)(a))) * b) >> 16)));
        }
    

        public virtual int32 div(int32 a, int32 b)
        {
        return ((int32)((((((int64)(a))) << 16) / b)));
        }
    

        public virtual int32 toInt(int32 fixed_)
        {
        return fixed_ >> 16;
        }
    }
}

