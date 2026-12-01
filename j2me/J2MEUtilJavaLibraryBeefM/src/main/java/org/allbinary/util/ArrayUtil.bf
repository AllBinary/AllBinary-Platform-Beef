// Generated Code Do Not Modify
namespace AllBinary
{

    public class ArrayUtil
    {
        public MathUtil mathUtil;
        public static ArrayUtil instance;

        static this()
        {
            ArrayUtil.instance = new ArrayUtil();
        }

        public this()
        {
            this.jfields_ArrayUtil();
        }

        public void jfields_ArrayUtil()
        {
            this.mathUtil = MathUtil.getInstance();
        }
    

        public static ArrayUtil getInstance()
        {
        return ArrayUtil.instance;
        }
    

        public virtual Object[] copyOf(Object[] original, int32 newLength)
        {
        return this.copyOfType(original, newLength, JR.getClass(original));
        }
    

        public virtual Object[] copyOfType(Object[] original, int32 newLength, String newType)
        {
        Object[] copy = new Object[newLength];
        JSystem.arraycopy(original, 0, copy, 0, this.mathUtil.min(((int32)original.Count), newLength));
        return copy;
        }
    

        public virtual int8[] copyOfbyte(int8[] original, int32 newLength)
        {
        int8[] copy = new int8[newLength];
        JSystem.arraycopy(original, 0, copy, 0, this.mathUtil.min(((int32)original.Count), newLength));
        return copy;
        }
    

        public virtual int16[] copyOfshort(int16[] original, int32 newLength)
        {
        int16[] copy = new int16[newLength];
        JSystem.arraycopy(original, 0, copy, 0, this.mathUtil.min(((int32)original.Count), newLength));
        return copy;
        }
    

        public virtual int32[] copyOfint(int32[] original, int32 newLength)
        {
        int32[] copy = new int32[newLength];
        JSystem.arraycopy(original, 0, copy, 0, this.mathUtil.min(((int32)original.Count), newLength));
        return copy;
        }
    

        public virtual int64[] copyOflong(int64[] original, int32 newLength)
        {
        int64[] copy = new int64[newLength];
        JSystem.arraycopy(original, 0, copy, 0, this.mathUtil.min(((int32)original.Count), newLength));
        return copy;
        }
    

        public virtual char16[] copyOfchar(char16[] original, int32 newLength)
        {
        char16[] copy = new char16[newLength];
        JSystem.arraycopy(original, 0, copy, 0, this.mathUtil.min(((int32)original.Count), newLength));
        return copy;
        }
    

        public virtual float[] copyOffloat(float[] original, int32 newLength)
        {
        float[] copy = new float[newLength];
        JSystem.arraycopy(original, 0, copy, 0, this.mathUtil.min(((int32)original.Count), newLength));
        return copy;
        }
    

        public virtual double[] copyOfdouble(double[] original, int32 newLength)
        {
        double[] copy = new double[newLength];
        JSystem.arraycopy(original, 0, copy, 0, this.mathUtil.min(((int32)original.Count), newLength));
        return copy;
        }
    

        public virtual bool[] copyOfboolean(bool[] original, int32 newLength)
        {
        bool[] copy = new bool[newLength];
        JSystem.arraycopy(original, 0, copy, 0, this.mathUtil.min(((int32)original.Count), newLength));
        return copy;
        }
    

        public virtual void reverse(int32[] intArray)
        {
        int32 length = ((int32)intArray.Count) - 1;
        int32 temp = 0;
        int32 size = length / 2;
        for (int32 index = 0; index <= size; index++)
        {
            temp = intArray[index];
            intArray[index] = intArray[length - index];
            intArray[length - index] = temp;
        }
        }
    

        public virtual void flip(int32[] intArray, int32 width, int32 height)
        {
        int32 length = height - 1;
        int32 temp = 0;
        int32 index = 0;
        int32 rowIndex = 0;
        for (int32 y = 0; y <= (length / 2); y++)
        {
            for (int32 x = 0; x < width; x++)
            {
                rowIndex = ((length - y) * width);
                index = x + (y * width);
                temp = intArray[index];
                intArray[index] = intArray[rowIndex + x];
                intArray[rowIndex + x] = temp;
            }
        }
        }
    

        public virtual String toStringFromTwoDimensionaArray(int32[][] twoDimensionalIntArray)
        {
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        int32 endIndex = ((int32)twoDimensionalIntArray.Count);
        int32 endIndex2 = ((int32)twoDimensionalIntArray[0].Count);
        for (int32 index = 0; index < endIndex; index++)
        {
            stringBuffer.append_(commonSeps.BRACE_OPEN);
            for (int32 index2 = 0; index2 < endIndex2; index2++)
            {
                stringBuffer.appendint(((int32)(twoDimensionalIntArray[index][index2])));
                stringBuffer.append_(commonSeps.COMMA_SEP);
            }
            stringBuffer.append_(commonSeps.BRACE_CLOSE);
            stringBuffer.append_(commonSeps.NEW_LINE);
        }
        return JR.toString(stringBuffer);
        }
    

        public virtual String toStringFromObjectArray(Object[] objectArray)
        {
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        for (int32 index = 0; index < ((int32)objectArray.Count); index++)
        {
            stringBuffer.append_(StringUtil.getInstance().toString(objectArray[index]));
            stringBuffer.append_(commonSeps.COMMA_SEP);
        }
        return JR.toString(stringBuffer);
        }
    

        public virtual String toStringFromByteArray(int8[] byteArray)
        {
        StringMaker stringBuffer = new StringMaker();
        CommonSeps commonSeps = CommonSeps.getInstance();
        for (int32 index = 0; index < ((int32)byteArray.Count); index++)
        {
            stringBuffer.appendbyte(byteArray[index]);
            stringBuffer.append_(commonSeps.COMMA_SEP);
        }
        return JR.toString(stringBuffer);
        }
    }
}

