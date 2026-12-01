// Generated Code Do Not Modify
namespace AllBinary
{

    public class GameMidletStateFactory
    {
        public LogUtil logUtil;
        public GameState currentGameState;
        public static GameMidletStateFactory INSTANCE;

        static this()
        {
            GameMidletStateFactory.INSTANCE = new GameMidletStateFactory();
        }

        public void jfields_GameMidletStateFactory()
        {
            this.logUtil = LogUtil.getInstance();
            this.currentGameState = GameStateFactory.getInstance().NO_GAME_STATE;
        }
    

        public this()
        {
            this.jfields_GameMidletStateFactory();
        }
    

        public static GameMidletStateFactory getInstance()
        {
        return GameMidletStateFactory.INSTANCE;
        }
    

        public virtual GameState getCurrentGameState()
        {
        return this.currentGameState;
        }
    

        public virtual void setCurrentGameState(GameState currentGameState)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().CURRENT).append_(" GameState: ").append_(StringUtil.getInstance().toString(currentGameState))), this, "setCurrentGameState");
        this.currentGameState = currentGameState;
        }
    }
}

