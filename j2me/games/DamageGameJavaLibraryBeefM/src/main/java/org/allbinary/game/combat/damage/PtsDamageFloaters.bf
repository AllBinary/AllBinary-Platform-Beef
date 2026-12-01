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

    public class PtsDamageFloaters : DamageFloaters
    {
        public BasicColorSetUtil basicSetColorUtil;
        public AllBinaryLayer layerInterface;
        public int32[] lastDamage;
        public char16[][] lastDamageString;
        public int32[] lastDamageStringSizeArray;
        public CircularIndexUtil circularIndexUtil;
        public PrimitiveLongUtil primitiveLongUtil;
        public MyRandomFactory myRandomFactory;
        public static BasicColorArrayIndexer basicColorArrayIndexer;

        static this()
        {
            PtsDamageFloaters.basicColorArrayIndexer = new BasicColorArrayIndexer(new BasicColor[] (BasicColorFactory.getInstance().WHITE, BasicColorFactory.getInstance().RED, BasicColorFactory.getInstance().YELLOW, BasicColorFactory.getInstance().BLUE));
        }

        public void jfields_PtsDamageFloaters()
        {
            this.basicSetColorUtil = BasicColorSetUtil.getInstance();
            this.lastDamage = new int32[5];
            this.lastDamageString = JR.newArray2<char16>(5, 0);
            this.lastDamageStringSizeArray = new int32[5];
            this.circularIndexUtil = CircularIndexUtil.createInstance(5);
            this.myRandomFactory = MyRandomFactory.getInstance();
        }
    

        public this(AllBinaryLayer layerInterface)
        {
            this.jfields_PtsDamageFloaters();
        this.primitiveLongUtil = PrimitiveLongUtil.createPowerOfTen(100000);
        this.layerInterface = layerInterface;
        char16[] CHAR_ARRAY = CharArrayFactory.getInstance().getZeroCharArray();
        for (int32 index = ((int32)this.lastDamageString.Count) - 1; index >= 0; index--)
        {
            this.lastDamageString[index] = CHAR_ARRAY;
        }
        }
    

        public override void add(int32 damage)
        {
        int32 index = this.circularIndexUtil.getIndex();
        this.lastDamage[index] = damage;
        this.lastDamageString[index] = this.primitiveLongUtil.getCharArray(this.lastDamage[index]);
        this.lastDamageStringSizeArray[index] = this.primitiveLongUtil.getCurrentTotalDigits();
        this.circularIndexUtil.next();
        }
    

        public override void paint(Graphics graphics)
        {
        ViewPositionBase viewPosition = this.layerInterface.getViewPosition();
        int32 x = viewPosition.getX();
        int32 y = viewPosition.getY();
        for (int32 index = ((int32)this.lastDamage.Count) - 1; index >= 0; index--)
        {
            if (this.lastDamage[index] != 0)
            {
                int32 delta = 10 * (index + 2);
                this.basicSetColorUtil.setBasicColorP(graphics, PtsDamageFloaters.basicColorArrayIndexer.get());
                graphics.drawChars(this.lastDamageString[index], 0, this.lastDamageStringSizeArray[index], x - this.myRandomFactory.getNextInt(delta), y - delta, 0);
                PtsDamageFloaters.basicColorArrayIndexer.next();
            }
            this.lastDamage[index] = 0;
        }
        }
    }
}

