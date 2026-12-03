// Generated Code Do Not Modify
namespace AllBinary
{

    public class AnalogLocationInputFactory
    {
        public BasicArrayList list;
        public static AnalogLocationInputFactory instance;

        static this()
        {
            AnalogLocationInputFactory.instance = new AnalogLocationInputFactory();
        }

        public void jfields_AnalogLocationInputFactory()
        {
            this.list = new BasicArrayListD();
        }
    

        public static AnalogLocationInputFactory getInstance()
        {
        return AnalogLocationInputFactory.instance;
        }
    

        public this()
        {
            this.jfields_AnalogLocationInputFactory();
        }
    

        public virtual void addPlayer(int32 playerInputId)
        {
        AnalogLocationInput analogLocationInput = AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT;
        if (playerInputId < this.list.size())
        {
            analogLocationInput = ((AnalogLocationInput)(Object)(this.list.get(playerInputId)));
        }
        if (JR.same(analogLocationInput, AnalogLocationInput.NULL_ANALOG_LOCATION_INPUT))
        {
            analogLocationInput = new AnalogLocationInput(playerInputId);
            this.list.add(analogLocationInput);
        }
        }
    

        public virtual AnalogLocationInput getInstanceForPlayer(int32 playerInputId)
        {
        return ((AnalogLocationInput)(Object)(this.list.get(playerInputId)));
        }
    

        public virtual BasicArrayList getList()
        {
        return this.list;
        }
    }
}

