// Generated Code Do Not Modify
namespace AllBinary
{

    public class TempExplosionWeaponLayer : SimpleWeaponLayer
    {
        public WeaponProperties weaponProperties;
        public TimeDelayHelper timeDelayHelper;

        public void jfields_TempExplosionWeaponLayer()
        {
            this.weaponProperties = new WeaponProperties(-1L, -1L, 0, 1000, ((int16)(0)));
            this.timeDelayHelper = new TimeDelayHelper(0);
        }
    

        public this(String name, Movement movement, Animation animationInterface, Rectangle rectangle, ViewPositionBase viewPosition, int32 timeDelay) : base(name, RemoteInfo.REMOTE_INFO, -1, movement, animationInterface, SimpleWeaponLayer.createDestroyed(), rectangle, viewPosition)
        {
            this.jfields_TempExplosionWeaponLayer();
        
        this.timeDelayHelper.delay = timeDelay;
        }
    

        public override void processTick(AllBinaryLayerManager allBinaryLayerManager)
        {
        if (this.timeDelayHelper.isTime(GameTickTimeDelayHelperFactory.getInstance().startTime))
        {
            this.getCollidableInferface().collide(this, this);
            this.totalDamage = this.getInitDamage() + 1;
        }
        base.processTick(allBinaryLayerManager);
        }
    }
}

