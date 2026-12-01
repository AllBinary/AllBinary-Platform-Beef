// Generated Code Do Not Modify
namespace AllBinary
{

    public class Collision2DProcessor : CollisionProcessor
    {

        public this()
        {
        }
    

        public override bool isCollision(AllBinaryLayer myLayer, AllBinaryLayer myLayer2)
        {
        if ((((myLayer2.getXP() >= myLayer.getX2()) || (myLayer2.getYP() >= myLayer.getY2())) || (myLayer2.getX2() <= myLayer.getXP())) || (myLayer2.getY2() <= myLayer.getYP()))
        {
            return false;
        }
        else
        {
            return true;
        }
        }
    }
}

