// Generated Code Do Not Modify
namespace AllBinary
{

    public class ObjectPermutationVisitor : Visitor
    {
        public Object[] data;
        public StringMaker stringBuilder;

        public void jfields_ObjectPermutationVisitor()
        {
            this.stringBuilder = new StringMaker();
        }
    

        public this(Object[] data)
        {
            this.jfields_ObjectPermutationVisitor();
        this.data = data;
        }
    

        public override Object visit(Object anyType)
        {
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        this.print(this.data, this.stringBuilder);
        return NullUtil.getInstance().NULL_OBJECT;
        }
    

        public virtual void print(Object[] data)
        {
        StringMaker stringBuilder = new StringMaker();
        this.print(data, stringBuilder);
        }
    

        public virtual void print(Object[] data, StringMaker stringBuilder)
        {
        TsUtil tsUtil = TsUtil.getInstance();
        int32 size = ((int32)data.Count);
        for (int32 i = 0; i < size; i++)
        {
            stringBuilder.appendint(tsUtil.hashCode(data[i]));
            stringBuilder.append_(CommonSeps.getInstance().SPACE);
        }
        JSystem.out_.println(JR.toString(stringBuilder));
        }
    }
}

