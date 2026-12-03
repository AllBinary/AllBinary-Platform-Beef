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

    public class BasicEventHandler : BasicEventHandlerInterface
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public EventStrings eventStrings;
        public BasicArrayList eventListenerInterfaceList;

        public void jfields_BasicEventHandler()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.eventStrings = EventStrings.getInstance();
        }
    

        public this()
        {
            this.jfields_BasicEventHandler();
        this.eventListenerInterfaceList = new BasicArrayListD();
        }
    

        public virtual void removeAllListeners()
        {
        this.eventListenerInterfaceList = new BasicArrayListD();
        }
    

        public virtual void addListeners(BasicArrayList vector)
        {
        EventListenerInterface eventListenerInterface = null;
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            eventListenerInterface = ((EventListenerInterface)(Object)(vector.get(index)));
            this.addListenerInterface(eventListenerInterface);
        }
        }
    

        public virtual void removeListeners(BasicArrayList vector)
        {
        EventListenerInterface eventListenerInterface = null;
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            eventListenerInterface = ((EventListenerInterface)(Object)(vector.get(index)));
            this.removeListener(eventListenerInterface);
        }
        }
    

        public virtual void addListenerSingleThreaded(EventListenerInterface eventListenerInterface)
        {
        if (!(this.eventListenerInterfaceList.contains(eventListenerInterface)))
        {
            this.eventListenerInterfaceList.add(eventListenerInterface);
        }
        }
    

        public virtual void addListenerInterface(EventListenerInterface eventListenerInterface)
        {
        if (!(this.eventListenerInterfaceList.contains(eventListenerInterface)))
        {
            this.eventListenerInterfaceList.add(eventListenerInterface);
        }
        }
    

        public virtual void removeListenerSingleThreaded(EventListenerInterface eventListenerInterface)
        {
        this.eventListenerInterfaceList.remove(eventListenerInterface);
        }
    

        public virtual void removeListener(EventListenerInterface eventListenerInterface)
        {
        this.eventListenerInterfaceList.remove(eventListenerInterface);
        }
    

        public virtual void fireEvent(AllBinaryEventObject eventObject)
        {
        EventListenerInterface eventListenerInterface = null;
        int32 index = 0;
        while (index < this.eventListenerInterfaceList.size())
        {
            {
                eventListenerInterface = ((EventListenerInterface)(Object)(this.eventListenerInterfaceList.get(index)));
                this.process(eventObject, eventListenerInterface);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.eventStrings.FIRE_EVENT, e);
            }
            index++;
        }
        }
    

        public virtual void process(AllBinaryEventObject eventObject, EventListenerInterface eventListenerInterface)
        {
        eventListenerInterface.onEvent(eventObject);
        }
    

        public virtual BasicArrayList getEventListenerInterfaceListP()
        {
        return this.eventListenerInterfaceList;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(this.eventStrings.TOTAL_LISTENERS);
        stringBuffer.appendint(this.eventListenerInterfaceList.size());
        EventListenerInterface eventListenerInterface = null;
        int32 index = 0;
        while (index < this.eventListenerInterfaceList.size())
        {
            {
                eventListenerInterface = ((EventListenerInterface)(Object)(this.eventListenerInterfaceList.get(index)));
                stringBuffer.append_(this.eventStrings.LISTENER_LABEL);
                stringBuffer.append_(JR.toString(eventListenerInterface));
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.TOSTRING, e);
            }
            index++;
        }
        return JR.toString(stringBuffer);
        }
    }
}

