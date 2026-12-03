// Generated Code Do Not Modify
namespace AllBinary
{

    public class MultiPlayerGameFeatureFactory
    {
        public static MultiPlayerGameFeatureFactory instance;

        static this()
        {
            MultiPlayerGameFeatureFactory.instance = new MultiPlayerGameFeatureFactory();
        }
    

        public static MultiPlayerGameFeatureFactory getInstance()
        {
        return MultiPlayerGameFeatureFactory.instance;
        }
    

        public this()
        {
        }
    

        public virtual void addCommands(Object anyType)
        {
        GameCommandsFactory gameCommandsFactory = GameCommandsFactory.getInstance();
        Canvas canvas = ((Canvas)(Object)(anyType));
        canvas.addCommand(gameCommandsFactory.QUIT_COMMAND);
        }
    }
}

