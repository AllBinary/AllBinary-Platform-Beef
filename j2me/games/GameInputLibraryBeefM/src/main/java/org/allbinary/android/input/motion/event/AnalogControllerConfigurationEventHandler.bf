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

    public class AnalogControllerConfigurationEventHandler : BasicEventHandler
    {
        public BasicArrayList list;
        public static AnalogControllerConfigurationEventHandler instance;

        static this()
        {
            AnalogControllerConfigurationEventHandler.instance = new AnalogControllerConfigurationEventHandler();
        }

        public void jfields_AnalogControllerConfigurationEventHandler()
        {
            this.list = new BasicArrayListD();
        }
    

        public static AnalogControllerConfigurationEventHandler getInstance()
        {
        return AnalogControllerConfigurationEventHandler.instance;
        }
    

        public this()
        {
            this.jfields_AnalogControllerConfigurationEventHandler();
        }
    

        public virtual void addListener(AnalogControllerConfigurationEventListenerInterface analogControllerConfigurationEventListenerInterface)
        {
        if (!(this.list.contains(analogControllerConfigurationEventListenerInterface)))
        {
            this.list.add(analogControllerConfigurationEventListenerInterface);
        }
        }
    

        public override void removeAllListeners()
        {
        this.list.clear();
        base.removeAllListeners();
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
                AnalogControllerConfigurationEventListenerInterface playerGameInput = ((AnalogControllerConfigurationEventListenerInterface)(Object)(this.list.objectArray[index]));
                playerGameInput.onAnalogControllerConfigurationEvent(((AnalogControllerConfigurationEvent)(Object)(eventObject)));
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
        AnalogControllerConfigurationEventListenerInterface analogControllerConfigurationEventListenerInterface = (((AnalogControllerConfigurationEventListenerInterface)(Object)(eventListenerInterface)));
        analogControllerConfigurationEventListenerInterface.onAnalogControllerConfigurationEvent(((AnalogControllerConfigurationEvent)(Object)(eventObject)));
        }
    }
}

