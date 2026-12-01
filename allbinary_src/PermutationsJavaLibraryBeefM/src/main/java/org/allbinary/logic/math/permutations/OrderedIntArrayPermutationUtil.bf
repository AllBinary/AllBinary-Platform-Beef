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

    public class OrderedIntArrayPermutationUtil
    {
        public String TOTAL_ITERATIONS_TABLE;
        public String FINISHED;
        public static OrderedIntArrayPermutationUtil instance;

        static this()
        {
            OrderedIntArrayPermutationUtil.instance = new OrderedIntArrayPermutationUtil();
        }

        public void jfields_OrderedIntArrayPermutationUtil()
        {
            this.TOTAL_ITERATIONS_TABLE = "Total Iterations: ";
            this.FINISHED = "\nFINISHED";
        }
    

        public static OrderedIntArrayPermutationUtil getInstance()
        {
        return OrderedIntArrayPermutationUtil.instance;
        }
    

        public this()
        {
            this.jfields_OrderedIntArrayPermutationUtil();
        }
    

        public virtual void getNext(int32[] data)
        {
        int32 length = ((int32)data.Count);
        int32 i = length - 1;
        while (data[i - 1] >= data[i])
        {
            i = i - 1;
        }
        int32 j = length;
        while (data[j - 1] <= data[i - 1])
        {
            j = j - 1;
        }
        this.swap(data, i - 1, j - 1);
        i++;
        j = length;
        while (i < j)
        {
            this.swap(data, i - 1, j - 1);
            i++;
            j--;
        }
        }
    

        public virtual void swap(int32[] data, int32 a, int32 b)
        {
        int32 temp = data[a];
        data[a] = data[b];
        data[b] = temp;
        }
    

        public virtual int64 factorial(int32 dataLength)
        {
        int64 temp = 1;
        if (dataLength > 1)
        {
            for (int32 i = 1; i <= dataLength; i++)
            {
                temp *= i;
            }
        }
        return temp;
        }
    

        public virtual void generate(int32[] data, Visitor visitor)
        {
        int64 iterations = this.factorial(((int32)data.Count));
        JSystem.out_.print(this.TOTAL_ITERATIONS_TABLE);
        JSystem.out_.println(iterations);
        for (int64 count = 0; count < (iterations - 1); count++)
        {
            this.getNext(data);
            visitor.visit(this);
        }
        JSystem.out_.println(this.FINISHED);
        }
    

        public static void main(String[] args)
        {
        int32 TOTAL = 3;
        int32[] data = new int32[TOTAL];
        for (int32 i = 0; i < TOTAL; i++)
        {
            data[i] = i;
        }
        IntPermutationVisitor permutationVisitor = new IntPermutationVisitor(data);
        String ORIGINAL_DATA_LABEL = "Original Data: ";
        JSystem.out_.print(ORIGINAL_DATA_LABEL);
        permutationVisitor.print(data, new StringMaker());
        OrderedIntArrayPermutationUtil.getInstance().generate(data, permutationVisitor);
        }
    }
}

