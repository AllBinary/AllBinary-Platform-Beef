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

    public class PlayerQueue
    {
        public CommonStrings commonStrings;
        public BasicArrayList list;
        public int32 max;
        public const String TOTAL = "Sounds In Queue: ";

        public void jfields_PlayerQueue()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.list = new BasicArrayListD();
        }
    

        public this(int32 max)
        {
            this.jfields_PlayerQueue();
        this.max = max;
        }
    

        public virtual void add(Sound sound)
        {
        {
            if (!(this.list.contains(sound)))
            {
                this.list.add(sound);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            PreLogUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD);
        }
        }
    

        public virtual bool process()
        {
        Sound sound = NoSound.getInstance();
        {
            bool played = false;
            if (this.list.size() > 0)
            {
                sound = ((Sound)(Object)(this.list.removeAt(0)));
                if (sound != null)
                {
                    sound.getPlayerP().start();
                }
                while (this.list.size() > this.max)
                {
                    this.list.removeAt(0);
                }
                played = true;
            }
            return played;
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            String resource = StringUtil.getInstance().EMPTY_STRING;
            if (sound != null)
            {
                resource = sound.getResource();
            }
            PreLogUtil.put(JR.toString(new StringMaker().append_(this.commonStrings.EXCEPTION_LABEL).append_(resource)), this, this.commonStrings.PROCESS);
            return false;
        }
        }
    

        public virtual void clear()
        {
        this.list.clear();
        }
    

        public override String toString()
        {
        return JR.toString(new StringMaker().append_(PlayerQueue.TOTAL).appendint(this.list.size()));
        }
    }
}

