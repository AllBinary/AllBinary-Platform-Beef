// Generated Code Do Not Modify
namespace AllBinary
{

    public class IntPermutationVisitor : Visitor
    {
        public int32[] data;
        public StringMaker stringBuilder;

        public void jfields_IntPermutationVisitor()
        {
            this.stringBuilder = new StringMaker();
        }
    

        public this(int32[] data)
        {
            this.jfields_IntPermutationVisitor();
        this.data = data;
        }
    

        public override Object visit(Object anyType)
        {
        this.stringBuilder.delete_(0, this.stringBuilder.length());
        this.print(this.data, this.stringBuilder);
        return NullUtil.getInstance().NULL_OBJECT;
        }
    

        public virtual void print(int32[] data)
        {
        StringMaker stringBuilder = new StringMaker();
        this.print(data, stringBuilder);
        }
    

        public virtual void print(int32[] data, StringMaker stringBuilder)
        {
        CommonSeps commonSeps = CommonSeps.getInstance();
        int32 size = ((int32)data.Count);
        for (int32 i = 0; i < size; i++)
        {
            stringBuilder.appendint(data[i]);
            stringBuilder.append_(commonSeps.SPACE);
        }
        JSystem.out_.println(JR.toString(stringBuilder));
        }
    }
}

