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

    public class BasicAI : ArtificialIntelligence, GameKeyEventSourceInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public GameKeyEventFactory gameKeyEventFactory;
        public AllBinaryLayer ownerLayerInterface;
        public GameInput gameInput;
        public int32 lastKey;
        public static Object AI_VISITOR;
        public static Object ID;

        static this()
        {
            BasicAI.AI_VISITOR = SmallIntegerSingletonFactory.getInstance().getAt(2);
            BasicAI.ID = SmallIntegerSingletonFactory.getInstance().getAt(1);
        }

        public void jfields_BasicAI()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.gameKeyEventFactory = GameKeyEventFactory.getInstance();
            this.lastKey = -1;
        }
    

        public this(AllBinaryLayer ownerLayerInterface, GameInput gameInput)
        {
            this.jfields_BasicAI();
        this.ownerLayerInterface = ownerLayerInterface;
        this.gameInput = gameInput;
        }
    

        public override void processAI(AllBinaryLayerManager allBinaryLayerManager)
        {
        { JR.Throw(new JException(this.commonStrings.NOT_IMPLEMENTED)); return; }
        }
    

        public virtual void processKeyAI(int32 key)
        {
        if (key != (-1))
        {
            this.gameInput.add(this.gameKeyEventFactory.getInstanceForKey(this, key));
        }
        }
    

        public virtual void setLastKey(int32 lastKey)
        {
        this.lastKey = lastKey;
        }
    

        public virtual int32 getLastKey()
        {
        return this.lastKey;
        }
    

        public virtual AllBinaryLayer getOwnerLayerInterface()
        {
        return this.ownerLayerInterface;
        }
    

        public virtual GameInput getGameInput()
        {
        return this.gameInput;
        }
    

        public virtual String getName()
        {
        return JR.getClass(this);
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(CommonSeps.getInstance().NEW_LINE);
        stringBuffer.append_(this.getName());
        stringBuffer.append_(" LastKey: ");
        stringBuffer.append_(CanvasUtil.getKeyName(this.getLastKey()));
        return JR.toString(stringBuffer);
        }
    

        public virtual int32 getSourceId()
        {
        return 1;
        }
    }
}

