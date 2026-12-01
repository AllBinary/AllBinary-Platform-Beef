// Generated Code Do Not Modify
namespace AllBinary
{

    public class PGUtil
    {
        public static PGUtil instance;

        static this()
        {
            PGUtil.instance = new PGUtil();
        }

        public this()
        {
        }
    

        public static PGUtil getInstance()
        {
        return PGUtil.instance;
        }
    

        public virtual void flattenCubicBezier(int32 x0, int32 y0, int32 x1, int32 y1, int32 x2, int32 y2, int32 x3, int32 y3, int32[] outX, int32[] outY, int32[] count, int32 maxPoints)
        {
        FixedPoint fixedPoint = FixedPoint.getInstance();
        int32 steps = 10;
        for (int32 i = 1; i <= steps; i++)
        {
            int32 t = fixedPoint.div(fixedPoint.toFixed(((double)(i))), fixedPoint.toFixed(steps));
            int32 mt = fixedPoint.ONE - t;
            int32 mt3 = fixedPoint.mul(fixedPoint.mul(mt, mt), mt);
            int32 mt2t3 = 3 * fixedPoint.mul(fixedPoint.mul(mt, mt), t);
            int32 mtt23 = 3 * fixedPoint.mul(fixedPoint.mul(mt, t), t);
            int32 t3 = fixedPoint.mul(fixedPoint.mul(t, t), t);
            int32 x = ((fixedPoint.mul(mt3, x0) + fixedPoint.mul(mt2t3, x1)) + fixedPoint.mul(mtt23, x2)) + fixedPoint.mul(t3, x3);
            int32 y = ((fixedPoint.mul(mt3, y0) + fixedPoint.mul(mt2t3, y1)) + fixedPoint.mul(mtt23, y2)) + fixedPoint.mul(t3, y3);
            if (count[0] < maxPoints)
            {
                outX[count[0]] = x;
                outY[count[0]] = y;
                count[0]++;
            }
        }
        }
    }
}

