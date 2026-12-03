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

    public class InputFactory
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public String KEY_CODE_LABEL;
        public String DEVICE_ID_LABEL;
        public int32 MAX;
        public Input[] inputIntegerArray;
        public Input NO_INPUT;
        public static Object instance;

        static this()
        {
            InputFactory.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_InputFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.KEY_CODE_LABEL = "KeyCode: ";
            this.DEVICE_ID_LABEL = "DeviceId: ";
            this.MAX = SmallIntegerSingletonFactory.getInstance().getMin();
            this.inputIntegerArray = new Input[this.MAX];
            this.NO_INPUT = new Input(0, this.commonStrings.UNKNOWN);
        }
    

        public static InputFactory getInstance()
        {
        if (JR.same(InputFactory.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            InputFactory.instance = new InputFactory();
        }
        return ((InputFactory)(Object)(InputFactory.instance));
        }
    

        public this()
        {
            this.jfields_InputFactory();
        int32 size = ((int32)this.inputIntegerArray.Count);
        for (int32 index = 0; index < size; index++)
        {
            this.inputIntegerArray[index] = this.NO_INPUT;
        }
        }
    

        public virtual void add(int32 id, Input input)
        {
        this.inputIntegerArray[id] = input;
        }
    

        public virtual Input getInstanceById(int32 id)
        {
            var id = id;
        if (id < 0)
        {
            id = -((id));
        }
        if (id > ((int32)this.inputIntegerArray.Count))
        {
            this.logUtil.putF(JR.toString(new StringMaker().append_("Warning id: ").appendint(id)), this, this.commonStrings.GET_INSTANCE);
            return this.NO_INPUT;
        }
        return this.inputIntegerArray[id];
        }
    }
}

