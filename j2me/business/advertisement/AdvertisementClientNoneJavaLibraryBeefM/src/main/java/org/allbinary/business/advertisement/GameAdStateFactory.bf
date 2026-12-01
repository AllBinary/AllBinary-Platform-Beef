// Generated Code Do Not Modify
namespace AllBinary
{

    public class GameAdStateFactory : GameAdStateFactoryInterface
    {
        public GameAdState[] gameAdStateArray;
        public GameAdState gameAdState;
        public static GameAdStateFactory instance;

        static this()
        {
            GameAdStateFactory.instance = new GameAdStateFactory();
        }

        public this()
        {
            this.jfields_GameAdStateFactory();
        }

        public void jfields_GameAdStateFactory()
        {
            this.gameAdStateArray = new GameAdState[] (new GameAdState(new AppNameLicensingAdConfiguration()));
            this.gameAdState = this.gameAdStateArray[0];
        }
    

        public static GameAdStateFactory getInstance()
        {
        return GameAdStateFactory.instance;
        }
    

        public virtual GameAdState getCurrentInstance()
        {
        return this.gameAdState;
        }
    

        public virtual GameAdStateBase getInstanceForApp(SoftwareInformation softwareInformation)
        {
        this.gameAdState = this.gameAdStateArray[0];
        return this.gameAdStateArray[0];
        }
    

        public virtual bool isEnabled()
        {
        return false;
        }
    }
}

