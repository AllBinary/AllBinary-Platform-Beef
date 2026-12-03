// Generated Code Do Not Modify
namespace AllBinary
{

    public class PlatformKeyFactory
    {
        public AndroidKeyFactory androidKeyFactory;
        public static Object instance;

        static this()
        {
            PlatformKeyFactory.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public this()
        {
            this.jfields_PlatformKeyFactory();
        }

        public void jfields_PlatformKeyFactory()
        {
            this.androidKeyFactory = ActivityFractureControllerUtilFactory.getInstance();
        }
    

        public static PlatformKeyFactory getInstance()
        {
        if (JR.same(PlatformKeyFactory.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            PlatformKeyFactory.instance = new PlatformKeyFactory();
        }
        return ((PlatformKeyFactory)(Object)(PlatformKeyFactory.instance));
        }
    

        public virtual String getString(int32 keyCode)
        {
        return AndroidGameKey.getString(keyCode);
        }
    

        public virtual bool isSubmission(Input input)
        {
        return this.androidKeyFactory.isSubmission(input);
        }
    

        public virtual bool isDelete(Input input)
        {
        return this.androidKeyFactory.isDelete(input);
        }
    

        public virtual bool isBackSpace(Input input)
        {
        return this.androidKeyFactory.isBackSpace(input);
        }
    

        public virtual bool isLeft(Input input)
        {
        return this.androidKeyFactory.isLeft(input);
        }
    

        public virtual bool isRight(Input input)
        {
        return this.androidKeyFactory.isRight(input);
        }
    

        public virtual bool isUp(Input input)
        {
        return this.androidKeyFactory.isUp(input);
        }
    

        public virtual bool isDown(Input input)
        {
        return this.androidKeyFactory.isDown(input);
        }
    

        public virtual bool isEnter(Input input)
        {
        return this.androidKeyFactory.isEnter(input);
        }
    }
}

