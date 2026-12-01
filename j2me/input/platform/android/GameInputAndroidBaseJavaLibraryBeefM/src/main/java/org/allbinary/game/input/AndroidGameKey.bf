// Generated Code Do Not Modify
namespace AllBinary
{

    public class AndroidGameKey : Input
    {
    

        public this(int32 keyCode, String name) : base(keyCode, name)
        {
        
        InputFactory inputFactory = InputFactory.getInstance();
        inputFactory.inputIntegerArray[this.getId()] = this;
        }
    

        public override String toString()
        {
        return JR.cat("AndroidGameKey: ", JR.str(base.toString()));
        }
    

        public static String getString(int32 keyCode)
        {
        Input input = InputFactory.getInstance().getInstanceById(keyCode);
        if (input != null)
        {
            return input.getName();
        }
        else
        {
            return StringUtil.getInstance().EMPTY_STRING;
        }
        }
    }
}

