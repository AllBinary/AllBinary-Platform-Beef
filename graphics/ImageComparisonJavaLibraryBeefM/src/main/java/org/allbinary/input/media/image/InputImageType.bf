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

    public class InputImageType
    {
        public String name;
        public int32 index;
        public static HashMap hashMap;
        public static BasicArrayList TYPE_VECTOR;
        public static InputImageType CAPTURE;
        public static InputImageType COMPARISON;
        public static InputImageType MOTION;

        static this()
        {
            InputImageType.hashMap = StdUtil.getInstance().createHashMap();
            InputImageType.TYPE_VECTOR = new BasicArrayListD();
            InputImageType.CAPTURE = new InputImageType("Capture", 0);
            InputImageType.COMPARISON = new InputImageType("Comparison", 1);
            InputImageType.MOTION = new InputImageType("Motion", 2);
        }
    

        public this(String name, int32 index)
        {
        this.name = name;
        this.index = index;
        InputImageType.TYPE_VECTOR.add(this);
        InputImageType.hashMap.put(this.getName(), this);
        }
    

        public override String toString()
        {
        return JR.cat("ImageType: ", JR.str(this.getName()));
        }
    

        public virtual String getName()
        {
        return this.name;
        }
    

        public static InputImageType getInstance(String imageTypeString)
        {
        return ((InputImageType)(Object)(InputImageType.hashMap.get(imageTypeString)));
        }
    

        public static BasicArrayList getAllAsVector()
        {
        return InputImageType.TYPE_VECTOR;
        }
    

        public virtual int32 getIndex()
        {
        return this.index;
        }
    }
}

