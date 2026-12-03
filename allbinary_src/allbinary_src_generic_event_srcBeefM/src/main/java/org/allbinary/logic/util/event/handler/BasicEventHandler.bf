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
        public BasicArrayList eventListenerInterfaceList;
        public const String PERFORMANCE_MESSAGE = "Use Custom onEvent Methods for needed optimization";

        public void jfields_BasicEventHandler()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this()
        {
            this.jfields_BasicEventHandler();
        this.eventListenerInterfaceList = new BasicArrayListD();
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        String LISTENER = " Listener: ";
        stringBuffer.append_("Total Listeners: ");
        stringBuffer.appendint(this.eventListenerInterfaceList.size());
        EventListenerInterface eventListenerInterface = null;
        int32 index = 0;
        while (index < this.eventListenerInterfaceList.size())
        {
            {
                eventListenerInterface = ((EventListenerInterface)(Object)(this.eventListenerInterfaceList.objectArray[index]));
                stringBuffer.append_(LISTENER);
                stringBuffer.append_(StringUtil.getInstance().toString(eventListenerInterface));
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.TOSTRING, e);
            }
            index++;
        }
        return JR.toString(stringBuffer);
        }
    

        public virtual void removeAllListeners()
        {
        this.eventListenerInterfaceList = new BasicArrayListD();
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
        int32 index = 0;
        EventListenerInterface eventListenerInterface = null;
        while (index < this.eventListenerInterfaceList.size())
        {
            {
                eventListenerInterface = ((EventListenerInterface)(Object)(this.eventListenerInterfaceList.objectArray[index]));
                this.process(eventObject, eventListenerInterface);
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                CommonStrings commonStrings = CommonStrings.getInstance();
                this.logUtil.put(commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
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
    }
}

