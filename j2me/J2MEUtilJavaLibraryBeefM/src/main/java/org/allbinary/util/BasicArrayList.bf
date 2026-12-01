// Generated Code Do Not Modify
namespace AllBinary
{

    public class BasicArrayList
    {
        public ArrayUtil arrayUtil;
        public Object[] objectArray;
        public int32 currentIndex;
        public const String SIZE = ", Size: ";

        public void jfields_BasicArrayList()
        {
            this.arrayUtil = ArrayUtil.getInstance();
            this.currentIndex = 0;
        }
    

        public this(Object[] objectArray)
        {
            this.jfields_BasicArrayList();
        this.objectArray = objectArray;
        }
    

        public virtual void addAt(int32 index, Object element)
        {
        if ((index > this.currentIndex) || (index < 0))
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(CommonLabels.getInstance().INDEX_LABEL);
            stringBuffer.appendint(index);
            stringBuffer.append_(BasicArrayList.SIZE);
            stringBuffer.appendint(this.currentIndex);
            { JR.Throw(new JIndexOutOfBoundsException(JR.toString(stringBuffer))); return; }
        }
        this.ensureCapacity(this.currentIndex + 1);
        JSystem.arraycopy(this.objectArray, index, this.objectArray, index + 1, this.currentIndex - index);
        this.objectArray[index] = element;
        this.currentIndex++;
        }
    

        public virtual bool add(Object anyType)
        {
        this.ensureCapacity(this.currentIndex + 1);
        this.objectArray[this.currentIndex++] = anyType;
        return true;
        }
    

        public virtual Object removeAt(int32 index)
        {
        if (index >= this.currentIndex)
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(CommonLabels.getInstance().INDEX_LABEL);
            stringBuffer.appendint(index);
            stringBuffer.append_(BasicArrayList.SIZE);
            stringBuffer.appendint(this.currentIndex);
            { JR.Throw(new JIndexOutOfBoundsException(JR.toString(stringBuffer))); return default; }
        }
        Object oldValue = this.objectArray[index];
        int32 numMoved = (this.currentIndex - index) - 1;
        if (numMoved > 0)
        {
            JSystem.arraycopy(this.objectArray, index + 1, this.objectArray, index, numMoved);
        }
        this.objectArray[--this.currentIndex] = null;
        return oldValue;
        }
    

        public virtual bool remove(Object anyType)
        {
        if (anyType == null)
        {
            for (int32 index = 0; index < this.currentIndex; index++)
            {
                if (this.objectArray[index] == null)
                {
                    int32 numMoved = (this.currentIndex - index) - 1;
                    if (numMoved > 0)
                    {
                        JSystem.arraycopy(this.objectArray, index + 1, this.objectArray, index, numMoved);
                    }
                    this.objectArray[--this.currentIndex] = null;
                    return true;
                }
            }
        }
        else
        {
            for (int32 index = 0; index < this.currentIndex; index++)
            {
                if ((JR.same(anyType, this.objectArray[index])) || JR.equals(anyType, this.objectArray[index]))
                {
                    int32 numMoved = (this.currentIndex - index) - 1;
                    if (numMoved > 0)
                    {
                        JSystem.arraycopy(this.objectArray, index + 1, this.objectArray, index, numMoved);
                    }
                    this.objectArray[--this.currentIndex] = null;
                    return true;
                }
            }
        }
        return false;
        }
    

        public virtual bool removeAll2(BasicArrayList list)
        {
        bool result = true;
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            if (this.remove(list.get(index)))
            {
            }
            else
            {
                result = false;
            }
        }
        return result;
        }
    

        public virtual bool addAll2(BasicArrayList list)
        {
        this.ensureCapacity(this.currentIndex + list.currentIndex);
        int32 listSize = list.currentIndex;
        for (int32 index = 0; index < listSize; index++)
        {
            this.objectArray[this.currentIndex++] = list.objectArray[index];
        }
        return true;
        }
    

        public virtual bool addAllList(BasicArrayList list)
        {
        Object[] newObjectArray = list.toArray();
        return this.addAll(newObjectArray);
        }
    

        public virtual bool addAll(Object[] newObjectArray)
        {
        int32 numSize = ((int32)newObjectArray.Count);
        this.ensureCapacity(this.currentIndex + numSize);
        JSystem.arraycopy(newObjectArray, 0, this.objectArray, this.currentIndex, numSize);
        this.currentIndex += numSize;
        return numSize != 0;
        }
    

        public virtual void ensureCapacity(int32 minSize)
        {
        int32 oldCapacity = ((int32)this.objectArray.Count);
        if (minSize > oldCapacity)
        {
            int32 newCapacity = ((oldCapacity * 3) >> 1) + 1;
            if (newCapacity < minSize)
            {
                newCapacity = minSize;
            }
            this.objectArray = this.arrayUtil.copyOf(this.objectArray, newCapacity);
        }
        }
    

        public virtual void trimToSize()
        {
        int32 oldCapacity = ((int32)this.objectArray.Count);
        if (this.currentIndex < oldCapacity)
        {
            this.objectArray = this.arrayUtil.copyOf(this.objectArray, this.currentIndex);
        }
        }
    

        public virtual int32 indexOf(Object anyType)
        {
        if (anyType == null)
        {
            for (int32 i = 0; i < this.currentIndex; i++)
            {
                if (this.objectArray[i] == null)
                {
                    return i;
                }
            }
        }
        else
        {
            for (int32 i = 0; i < this.currentIndex; i++)
            {
                if (JR.equals(anyType, this.objectArray[i]))
                {
                    return i;
                }
            }
        }
        return -1;
        }
    

        public virtual int32 lastIndexOf(Object anyType)
        {
        if (anyType == null)
        {
            for (int32 i = this.currentIndex - 1; i >= 0; i--)
            {
                if (this.objectArray[i] == null)
                {
                    return i;
                }
            }
        }
        else
        {
            for (int32 i = this.currentIndex - 1; i >= 0; i--)
            {
                if (JR.equals(anyType, this.objectArray[i]))
                {
                    return i;
                }
            }
        }
        return -1;
        }
    

        public virtual Object get(int32 index)
        {
        if (index >= this.currentIndex)
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(CommonLabels.getInstance().INDEX_LABEL);
            stringBuffer.appendint(index);
            stringBuffer.append_(BasicArrayList.SIZE);
            stringBuffer.appendint(this.currentIndex);
            { JR.Throw(new JIndexOutOfBoundsException(JR.toString(stringBuffer))); return default; }
        }
        return this.objectArray[index];
        }
    

        public virtual Object set(int32 index, Object element)
        {
        if (index >= this.currentIndex)
        {
            StringMaker stringBuffer = new StringMaker();
            stringBuffer.append_(CommonLabels.getInstance().INDEX_LABEL);
            stringBuffer.appendint(index);
            stringBuffer.append_(BasicArrayList.SIZE);
            stringBuffer.appendint(this.currentIndex);
            { JR.Throw(new JIndexOutOfBoundsException(JR.toString(stringBuffer))); return default; }
        }
        Object oldValue = this.objectArray[index];
        this.objectArray[index] = element;
        return oldValue;
        }
    

        public virtual void clear()
        {
        for (int32 i = 0; i < this.currentIndex; i++)
        {
            this.objectArray[i] = null;
        }
        this.currentIndex = 0;
        }
    

        public virtual int32 size()
        {
        return this.currentIndex;
        }
    

        public virtual bool isEmpty()
        {
        return this.currentIndex == 0;
        }
    

        public virtual bool contains(Object anyType)
        {
        return this.indexOf(anyType) >= 0;
        }
    

        public virtual Object[] toArray()
        {
        return this.arrayUtil.copyOf(this.objectArray, this.currentIndex);
        }
    

        public virtual Object[] toArrayType(Object[] objectArray)
        {
        if (((int32)objectArray.Count) < this.currentIndex)
        {
            return this.arrayUtil.copyOfType(this.objectArray, this.currentIndex, JR.getClass(objectArray));
        }
        JSystem.arraycopy(this.objectArray, 0, objectArray, 0, this.currentIndex);
        if (((int32)objectArray.Count) > this.currentIndex)
        {
            objectArray[this.currentIndex] = null;
        }
        return objectArray;
        }
    

        public virtual Object clone()
        {
        int32 size = this.size();
        BasicArrayList list = new BasicArrayListS(size);
        Object anyType = null;
        for (int32 index = 0; index < size; index++)
        {
            anyType = this.objectArray[index];
            list.add(anyType);
        }
        return list;
        }
    

        public override String toString()
        {
        String COMMA_SEP = CommonSeps.getInstance().COMMA_SEP;
        StringMaker stringBuffer = new StringMaker();
        for (int32 index = 0; index < this.currentIndex; index++)
        {
            stringBuffer.append_(JR.toString(this.objectArray[index]));
            stringBuffer.append_(COMMA_SEP);
        }
        return JR.toString(stringBuffer);
        }
    }
}

