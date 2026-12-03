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

    public class TestingInputSingleton : AllBinaryGameLayer, GameInputInterface
    {
        public GameInputProcessor[] inputProcessorArray;
        public PaintableInterface testInputPaintable;
        public static TestingInputSingleton instance;

        static this()
        {
            TestingInputSingleton.instance = new TestingInputSingleton();
        }

        public void jfields_TestingInputSingleton()
        {
            this.inputProcessorArray = new GameInputProcessor[InputFactory.getInstance().MAX];
            this.testInputPaintable = NullPaintable.getInstance();
        }
    

        public static TestingInputSingleton getInstance()
        {
        return TestingInputSingleton.instance;
        }
    

        public this() : base(StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPosition.getInstanceD())
        {
            this.jfields_TestingInputSingleton();
        
        GameInputProcessorUtil.init(this.inputProcessorArray);
        }
    

        public virtual void initInputProcessors()
        {
        }
    

        public virtual void initInputProcessorsForTestInput(TestInputInterface aTestInputInterface)
        {
        TestInputInterface testInputInterface = aTestInputInterface;
        this.testInputPaintable = testInputInterface;
        this.inputProcessorArray[Canvas.UP] = new TestingInputSingleton_jAnon1(this, testInputInterface);
        this.inputProcessorArray[Canvas.DOWN] = new TestingInputSingleton_jAnon2(this, testInputInterface);
        this.inputProcessorArray[Canvas.LEFT] = new TestingInputSingleton_jAnon3(this, testInputInterface);
        this.inputProcessorArray[Canvas.RIGHT] = new TestingInputSingleton_jAnon4(this, testInputInterface);
        this.inputProcessorArray[Canvas.KEY_NUM7] = new TestingInputSingleton_jAnon5(this, testInputInterface);
        this.inputProcessorArray[Canvas.KEY_NUM9] = new TestingInputSingleton_jAnon6(this, testInputInterface);
        GameInputProcessorUtil.init(this.inputProcessorArray);
        }
    

        public virtual void processInputList(AllBinaryLayerManager allbinaryLayerManager, BasicArrayList list)
        {
        int32 key = 0;
        GameKeyEvent gameKeyEvent = null;
        int32 size = list.size();
        for (int32 index = 0; index < size; index++)
        {
            gameKeyEvent = (((GameKeyEvent)(Object)(list.objectArray[index])));
            key = gameKeyEvent.getKey();
            this.inputProcessorArray[key].processEvent(allbinaryLayerManager, GameKeyEvent.NONE);
        }
        }
    

        public override void processInput(AllBinaryLayerManager allbinaryLayerManager)
        {
        this.processInputList(allbinaryLayerManager, this.getGameKeyEventList());
        this.getGameKeyEventList().clear();
        }
    

        public override void paint(Graphics graphics)
        {
        this.testInputPaintable.paint(graphics);
        }
    

        public override bool implmentsGameInputInterface()
        {
        return true;
        }
    }

    public class TestingInputSingleton_jAnon1 : GameInputProcessor
    {
        public TestingInputSingleton jouter;
        public TestInputInterface jc_testInputInterface;

        public this(TestingInputSingleton jouter, TestInputInterface jc_testInputInterface) : base()
        {
            this.jouter = jouter;
            this.jc_testInputInterface = jc_testInputInterface;
        }

        public override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
        {
                this.jc_testInputInterface.up();
        }
    }

    public class TestingInputSingleton_jAnon2 : GameInputProcessor
    {
        public TestingInputSingleton jouter;
        public TestInputInterface jc_testInputInterface;

        public this(TestingInputSingleton jouter, TestInputInterface jc_testInputInterface) : base()
        {
            this.jouter = jouter;
            this.jc_testInputInterface = jc_testInputInterface;
        }

        public override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
        {
                this.jc_testInputInterface.down();
        }
    }

    public class TestingInputSingleton_jAnon3 : GameInputProcessor
    {
        public TestingInputSingleton jouter;
        public TestInputInterface jc_testInputInterface;

        public this(TestingInputSingleton jouter, TestInputInterface jc_testInputInterface) : base()
        {
            this.jouter = jouter;
            this.jc_testInputInterface = jc_testInputInterface;
        }

        public override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
        {
                this.jc_testInputInterface.left();
        }
    }

    public class TestingInputSingleton_jAnon4 : GameInputProcessor
    {
        public TestingInputSingleton jouter;
        public TestInputInterface jc_testInputInterface;

        public this(TestingInputSingleton jouter, TestInputInterface jc_testInputInterface) : base()
        {
            this.jouter = jouter;
            this.jc_testInputInterface = jc_testInputInterface;
        }

        public override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
        {
                this.jc_testInputInterface.right();
        }
    }

    public class TestingInputSingleton_jAnon5 : GameInputProcessor
    {
        public TestingInputSingleton jouter;
        public TestInputInterface jc_testInputInterface;

        public this(TestingInputSingleton jouter, TestInputInterface jc_testInputInterface) : base()
        {
            this.jouter = jouter;
            this.jc_testInputInterface = jc_testInputInterface;
        }

        public override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
        {
                this.jc_testInputInterface.strafeLeft();
        }
    }

    public class TestingInputSingleton_jAnon6 : GameInputProcessor
    {
        public TestingInputSingleton jouter;
        public TestInputInterface jc_testInputInterface;

        public this(TestingInputSingleton jouter, TestInputInterface jc_testInputInterface) : base()
        {
            this.jouter = jouter;
            this.jc_testInputInterface = jc_testInputInterface;
        }

        public override void processEvent(AllBinaryLayerManager allbinaryLayerManager, GameKeyEvent gameKeyEvent)
        {
                this.jc_testInputInterface.strafeRight();
        }
    }
}

