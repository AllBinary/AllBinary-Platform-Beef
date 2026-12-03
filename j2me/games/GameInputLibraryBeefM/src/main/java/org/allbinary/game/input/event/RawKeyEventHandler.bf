// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2022 AllBinary 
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

    public class RawKeyEventHandler
    {
        public LogUtil logUtil;
        public BasicArrayList eventListenerInterfaceList;
        public static RawKeyEventHandler instance;
        public const String TOTAL_LISTENERS = "Total Listeners: ";
        public const String LISTENER_LABEL = " Listener: ";

        static this()
        {
            RawKeyEventHandler.instance = new RawKeyEventHandler();
        }

        public void jfields_RawKeyEventHandler()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public static RawKeyEventHandler getInstance()
        {
        return RawKeyEventHandler.instance;
        }
    

        public this()
        {
            this.jfields_RawKeyEventHandler();
        this.eventListenerInterfaceList = new BasicArrayListD();
        }
    

        public virtual void removeAllListeners()
        {
        this.eventListenerInterfaceList = new BasicArrayListD();
        }
    

        public virtual void addListeners(BasicArrayList vector)
        {
        RawKeyEventListener eventListenerInterface = null;
        int32 size = vector.size();
        for (int32 index = 0; index < size; index++)
        {
            eventListenerInterface = ((RawKeyEventListener)(Object)(vector.get(index)));
            this.addListener(eventListenerInterface);
        }
        }
    

        public virtual void addListenerSingleThreaded(RawKeyEventListener eventListenerInterface)
        {
        if (!(this.eventListenerInterfaceList.contains(eventListenerInterface)))
        {
            this.eventListenerInterfaceList.add(eventListenerInterface);
        }
        }
    

        public virtual void addListener(RawKeyEventListener eventListenerInterface)
        {
        if (!(this.eventListenerInterfaceList.contains(eventListenerInterface)))
        {
            this.eventListenerInterfaceList.add(eventListenerInterface);
        }
        }
    

        public virtual void removeListenerSingleThreaded(RawKeyEventListener eventListenerInterface)
        {
        this.eventListenerInterfaceList.remove(eventListenerInterface);
        }
    

        public virtual void removeListener(RawKeyEventListener eventListenerInterface)
        {
        this.eventListenerInterfaceList.remove(eventListenerInterface);
        }
    

        public virtual void fireEvent(int32 keyCode, int32 deviceId, bool repeated)
        {
        RawKeyEventListener eventListenerInterface = null;
        int32 index = 0;
        while (index < this.eventListenerInterfaceList.size())
        {
            {
                eventListenerInterface = ((RawKeyEventListener)(Object)(this.eventListenerInterfaceList.get(index)));
                this.process(keyCode, deviceId, repeated, eventListenerInterface);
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
    

        public virtual void process(int32 keyCode, int32 deviceId, bool repeated, RawKeyEventListener eventListenerInterface)
        {
        eventListenerInterface.onEventRaw(keyCode, deviceId, repeated);
        }
    

        public virtual BasicArrayList getEventListenerInterfaceListP()
        {
        return this.eventListenerInterfaceList;
        }
    

        public override String toString()
        {
        StringMaker stringBuffer = new StringMaker();
        stringBuffer.append_(RawKeyEventHandler.TOTAL_LISTENERS);
        stringBuffer.appendint(this.eventListenerInterfaceList.size());
        RawKeyEventListener eventListenerInterface = null;
        int32 index = 0;
        while (index < this.eventListenerInterfaceList.size())
        {
            {
                eventListenerInterface = ((RawKeyEventListener)(Object)(this.eventListenerInterfaceList.get(index)));
                stringBuffer.append_(RawKeyEventHandler.LISTENER_LABEL);
                stringBuffer.append_(JR.toString(eventListenerInterface));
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
    }
}

