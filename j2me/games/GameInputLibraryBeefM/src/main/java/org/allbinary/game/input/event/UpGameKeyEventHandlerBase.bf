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

    public class UpGameKeyEventHandlerBase : BasicEventHandler
    {
        public BasicArrayList list;
        public const String TOTAL_LISTENERS = " Total PlayerGameInput Listeners: ";
        public const String LISTENER_LABEL = " PlayerGameInput Listener: ";

        public void jfields_UpGameKeyEventHandlerBase()
        {
            this.list = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_UpGameKeyEventHandlerBase();
        }
    

        public virtual void addListener(PlayerGameInput playerGameInput)
        {
        if (!(this.list.contains(playerGameInput)))
        {
            this.list.add(playerGameInput);
        }
        }
    

        public override void removeAllListeners()
        {
        this.list.clear();
        base.removeAllListeners();
        }
    

        public override void removeListenerSingleThreaded(EventListenerInterface eventListenerInterface)
        {
        this.list.remove(eventListenerInterface);
        base.removeListenerSingleThreaded(eventListenerInterface);
        }
    

        public override void removeListener(EventListenerInterface eventListenerInterface)
        {
        this.list.remove(eventListenerInterface);
        base.removeListener(eventListenerInterface);
        }
    

        public override void fireEvent(AllBinaryEventObject eventObject)
        {
        for (int32 index = this.list.size(); (--index) >= 0; )
        {
            {
                PlayerGameInput playerGameInput = ((PlayerGameInput)(Object)(this.list.objectArray[index]));
                playerGameInput.onUpGameKeyEvent(((GameKeyEvent)(Object)(eventObject)));
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        base.fireEvent(eventObject);
        }
    

        public override void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        UpGameKeyEventListenerInterface upGameKeyEventListenerInterface = ((UpGameKeyEventListenerInterface)(Object)(eventListenerInterface));
        upGameKeyEventListenerInterface.onUpGameKeyEvent(((GameKeyEvent)(Object)(eventObject)));
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        int32 size = this.list.size();
        stringBuffer.append_(base.toString());
        stringBuffer.append_(UpGameKeyEventHandlerBase.TOTAL_LISTENERS);
        stringBuffer.appendint(size);
        for (int32 index = 0; index < size; index++)
        {
            {
                EventListenerInterface eventListenerInterface = ((EventListenerInterface)(Object)(this.list.get(index)));
                stringBuffer.append_(UpGameKeyEventHandlerBase.LISTENER_LABEL);
                stringBuffer.append_(JR.toString(eventListenerInterface));
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.TOSTRING, e);
            }
        }
        return JR.toString(stringBuffer);
        }
    }
}

