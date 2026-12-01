// Generated Code Do Not Modify
namespace AllBinary
{

    public class StringMaker
    {
        public char16[] charArray;
        public int32 currentLength;
    

        public this()
        {
        this.charArray = new char16[20];
        }
    

        public virtual StringMaker append_(String string_)
        {
        int32 stringLength = JString.length(string_);
        this.ensureCapacity(this.currentLength + stringLength);
        JString.getChars(string_, 0, stringLength, this.charArray, this.currentLength);
        this.currentLength += stringLength;
        return this;
        }
    

        public virtual StringMaker appendchar(char16 c)
        {
        this.ensureCapacity(this.currentLength + 1);
        this.charArray[this.currentLength++] = c;
        return this;
        }
    

        public virtual StringMaker appendCharArray(char16[] charArray, int32 start, int32 end)
        {
        this.ensureCapacity(this.currentLength + (end - start));
        for (int32 index = start; index < end; index++)
        {
            this.charArray[this.currentLength++] = charArray[index];
        }
        return this;
        }
    

        public virtual StringMaker appendbyte(int8 b)
        {
        this.append_(JInteger.toString(b));
        return this;
        }
    

        public virtual StringMaker appendshort(int16 b)
        {
        this.append_(JInteger.toString(b));
        return this;
        }
    

        public virtual StringMaker appendint(int32 i)
        {
        this.append_(JInteger.toString(i));
        return this;
        }
    

        public virtual StringMaker appendlong(int64 l)
        {
        this.append_(JLong.toString(l));
        return this;
        }
    

        public virtual StringMaker appendfloat(float f)
        {
        this.append_(JFloat.toString(f));
        return this;
        }
    

        public virtual StringMaker appendboolean(bool bool_)
        {
        if (bool_)
        {
            this.ensureCapacity(this.currentLength + 4);
            this.charArray[this.currentLength++] = ((char16)'t');
            this.charArray[this.currentLength++] = ((char16)'r');
            this.charArray[this.currentLength++] = ((char16)'u');
            this.charArray[this.currentLength++] = ((char16)'e');
        }
        else
        {
            this.ensureCapacity(this.currentLength + 5);
            this.charArray[this.currentLength++] = ((char16)'f');
            this.charArray[this.currentLength++] = ((char16)'a');
            this.charArray[this.currentLength++] = ((char16)'l');
            this.charArray[this.currentLength++] = ((char16)'s');
            this.charArray[this.currentLength++] = ((char16)'e');
        }
        return this;
        }
    

        public virtual void ensureCapacity(int32 minSize)
        {
        int32 oldCapacity = ((int32)this.charArray.Count);
        if (minSize > oldCapacity)
        {
            int32 newCapacity = oldCapacity * 3;
            if (newCapacity < minSize)
            {
                newCapacity = minSize;
            }
            char16[] copy = new char16[newCapacity];
            int32 min = this.min(((int32)this.charArray.Count), newCapacity);
            JSystem.arraycopy(this.charArray, 0, copy, 0, min);
            this.charArray = copy;
        }
        }
    

        public virtual int32 min(int32 value, int32 value2)
        {
        return (((value <= value2)) ? (value) : (value2));
        }
    

        public virtual StringMaker delete_(int32 start, int32 end)
        {
        this.currentLength -= (end - start);
        return this;
        }
    

        public virtual int32 length()
        {
        return this.currentLength;
        }
    

        public override String toString()
        {
        return JString.newString(this.charArray, 0, this.currentLength);
        }
    }
}

