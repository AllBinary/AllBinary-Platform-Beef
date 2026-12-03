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

    public class UpKeyEventHandlerBase : BasicEventHandler
    {
        public BasicArrayList list;
        public const String TOTAL_LISTENERS = " Total PlayerGameInput Listeners: ";
        public const String LISTENER_LABEL = " PlayerGameInput Listener: ";

        public void jfields_UpKeyEventHandlerBase()
        {
            this.list = new BasicArrayListD();
        }
    

        public this()
        {
            this.jfields_UpKeyEventHandlerBase();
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
    

        public virtual void fireEventForInteger(Object eventObject)
        {
        for (int32 index = this.list.size(); (--index) >= 0; )
        {
            {
                PlayerGameInput playerGameInput = ((PlayerGameInput)(Object)(this.list.objectArray[index]));
                playerGameInput.onUpKeyEvent(eventObject);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        int32 index = 0;
        EventListenerInterface eventListenerInterface = null;
        while (index < this.eventListenerInterfaceList.size())
        {
            {
                eventListenerInterface = ((EventListenerInterface)(Object)(this.eventListenerInterfaceList.get(index)));
                this.processForInteger(eventObject, eventListenerInterface);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
            index++;
        }
        }
    

        public virtual void processForInteger(Object eventObject, EventListenerInterface eventListenerInterface)
        {
        UpKeyEventListenerInterface upKeyEventListenerInterface = ((UpKeyEventListenerInterface)(Object)(eventListenerInterface));
        upKeyEventListenerInterface.onUpKeyEvent(eventObject);
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(base.toString());
        stringBuffer.append_(UpKeyEventHandlerBase.TOTAL_LISTENERS);
        stringBuffer.appendint(this.list.size());
        for (int32 index = 0; index < this.list.size(); index++)
        {
            {
                EventListenerInterface eventListenerInterface = ((EventListenerInterface)(Object)(this.list.get(index)));
                stringBuffer.append_(UpKeyEventHandlerBase.LISTENER_LABEL);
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

