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

    public class InputToGameKeyMapping : InputMapping
    {
        public GameKeyFactory gameKeyFactory;
        public GameKey[] mappedGameKeys;
        public GameKey[] platformToGameKeyMapping;
        public GameKey[] negativePlatformToGameKeyMapping;
        public static Object instance;

        static this()
        {
            InputToGameKeyMapping.instance = NullUtil.getInstance().NULL_OBJECT;
        }

        public void jfields_InputToGameKeyMapping()
        {
            this.gameKeyFactory = GameKeyFactory.getInstance();
            this.mappedGameKeys = new GameKey[] (this.gameKeyFactory.UP, this.gameKeyFactory.DOWN, this.gameKeyFactory.LEFT, this.gameKeyFactory.RIGHT);
            this.platformToGameKeyMapping = new GameKey[InputFactory.getInstance().MAX];
            this.negativePlatformToGameKeyMapping = new GameKey[0];
        }
    

        public static InputToGameKeyMapping getNullInstance()
        {
        if (JR.same(InputToGameKeyMapping.instance, NullUtil.getInstance().NULL_OBJECT))
        {
            InputToGameKeyMapping.instance = new InputToGameKeyMapping();
        }
        return ((InputToGameKeyMapping)(Object)(InputToGameKeyMapping.instance));
        }
    

        public this()
        {
            this.jfields_InputToGameKeyMapping();
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.CONSTRUCTOR);
        this.clear();
        }
    

        public void clear()
        {
        for (int32 index = ((int32)this.platformToGameKeyMapping.Count) - 1; index >= 0; index--)
        {
            this.platformToGameKeyMapping[index] = this.gameKeyFactory.NONE;
        }
        }
    

        public override void removeAll()
        {
        base.removeAll();
        this.clear();
        }
    

        public override void addMapping(InputToGameKeyMapping inputToGameKeyMapping)
        {
        for (int32 index = inputToGameKeyMapping.getMaxMappable() - 1; index >= 0; index--)
        {
            Input input = inputToGameKeyMapping.getInstance(index);
            if (!JR.same(input, this.gameKeyFactory.NONE))
            {
                this.addAll(input, inputToGameKeyMapping.getMappedInput(input));
            }
        }
        }
    

        public void addAll(Input input, BasicArrayList list)
        {
        for (int32 index = list.size() - 1; index >= 0; index--)
        {
            Input mappedToInput = ((Input)(Object)(list.objectArray[index]));
            this.add(input, mappedToInput);
        }
        }
    

        public override void add(Input input, Input mappedToInput)
        {
        base.add(input, mappedToInput);
        this.set(input, mappedToInput);
        }
    

        public override void remove(Input input, Input mappedToInput)
        {
        this.logUtil.putF(JR.toString(new StringMaker().append_(CommonLabels.getInstance().START_LABEL).append_(StringUtil.getInstance().toString(input)).append_(" == ").append_(StringUtil.getInstance().toString(mappedToInput))), this, "InputToGameKeyMapping::remove");
        base.remove(input, mappedToInput);
        this.set(input, this.gameKeyFactory.NONE);
        }
    

        public void set(Input input, Input mappedToInput)
        {
        int32 id = mappedToInput.getId();
        if ((id >= 0) && (id < ((int32)this.platformToGameKeyMapping.Count)))
        {
            this.platformToGameKeyMapping[id] = ((GameKey)(Object)(input));
        }
        }
    

        public virtual int32 getMaxMappable()
        {
        return ((int32)this.platformToGameKeyMapping.Count);
        }
    

        public virtual BasicArrayList getReverseInstance(int32 id)
        {
        BasicArrayList list = new BasicArrayListD();
        InputFactory inputFactory = InputFactory.getInstance();
        for (int32 index = 0; index < ((int32)this.platformToGameKeyMapping.Count); index++)
        {
            if (this.platformToGameKeyMapping[index].getId() == id)
            {
                Input input = inputFactory.getInstanceById(index);
                if (input != null)
                {
                    list.add(input);
                }
            }
        }
        return list;
        }
    

        public void initGameKey(Canvas canvas, GameKey gameKey)
        {
        int32 key = canvas.getKeyCode(gameKey.getId());
        if ((key < 0) && ((-((key))) < ((int32)this.negativePlatformToGameKeyMapping.Count)))
        {
            this.negativePlatformToGameKeyMapping[-((key))] = gameKey;
        }
        else if (key > 0)
        {
            if (JR.same(this.platformToGameKeyMapping[key], this.gameKeyFactory.NONE))
            {
                this.platformToGameKeyMapping[key] = gameKey;
            }
        }
        else
        {
            PreLogUtil.putOE(JR.toString(new StringMaker().append_(JR.toString(gameKey)).append_(CommonSeps.getInstance().COLON_SEP).appendint(key)), this, this.commonStrings.INIT, new JException());
        }
        }
    

        public int32 getSmallestCanvasGameKeyCode(Canvas canvas)
        {
        int32 nextKey = 0;
        int32 smallestKey = 0;
        for (int32 index = ((int32)this.mappedGameKeys.Count); (--index) >= 0; )
        {
            nextKey = canvas.getKeyCode(this.mappedGameKeys[index].getId());
            if (nextKey < smallestKey)
            {
                smallestKey = nextKey;
            }
        }
        return smallestKey;
        }
    

        public virtual void init(Canvas canvas)
        {
        {
            GameKey[] negativePlatformToGameKeyMapping = new GameKey[0];
            int32 smallestKey = this.getSmallestCanvasGameKeyCode(canvas);
            if (smallestKey < 0)
            {
                smallestKey--;
                if (smallestKey < (-256))
                {
                    smallestKey = -256;
                }
                negativePlatformToGameKeyMapping = new GameKey[-((smallestKey))];
                for (int32 index = ((int32)negativePlatformToGameKeyMapping.Count); (--index) >= 0; )
                {
                    negativePlatformToGameKeyMapping[index] = this.gameKeyFactory.NONE;
                }
                this.negativePlatformToGameKeyMapping = negativePlatformToGameKeyMapping;
            }
            for (int32 index = ((int32)this.mappedGameKeys.Count); (--index) >= 0; )
            {
                this.initGameKey(canvas, this.mappedGameKeys[index]);
            }
        }
        if (JR.jcatching)
        {
            JThrowable t = (JThrowable)(JR.jcaught);
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, t);
        }
        }
    

        public virtual GameKey getInstanceForCanvas(Canvas canvas, int32 id)
        {
        if ((id >= 0) && (id < ((int32)this.platformToGameKeyMapping.Count)))
        {
            return this.platformToGameKeyMapping[id];
        }
        else if ((id < 0) && ((-((id))) < ((int32)this.negativePlatformToGameKeyMapping.Count)))
        {
            return this.negativePlatformToGameKeyMapping[-((id))];
        }
        else
        {
            return this.gameKeyFactory.NONE;
        }
        }
    

        public virtual GameKey getInstance(int32 id)
        {
        if ((id >= 0) && (id < ((int32)this.platformToGameKeyMapping.Count)))
        {
            return this.platformToGameKeyMapping[id];
        }
        else if ((id < 0) && ((-((id))) < ((int32)this.negativePlatformToGameKeyMapping.Count)))
        {
            return this.negativePlatformToGameKeyMapping[-((id))];
        }
        else
        {
            return this.gameKeyFactory.NONE;
        }
        }
    }
}

