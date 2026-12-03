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

    public class DestroyedEventHandler : BasicEventHandler
    {
        public BasicArrayList list;
        public static DestroyedEventHandler instance;

        static this()
        {
            DestroyedEventHandler.instance = new DestroyedEventHandler();
        }

        public void jfields_DestroyedEventHandler()
        {
            this.list = new BasicArrayListD();
        }
    

        public static DestroyedEventHandler getInstance()
        {
        return DestroyedEventHandler.instance;
        }
    

        public this()
        {
            this.jfields_DestroyedEventHandler();
        }
    

        public virtual void addListener(CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer)
        {
        if (!(this.list.contains(collidableDestroyableDamageableLayer)))
        {
            this.list.add(collidableDestroyableDamageableLayer);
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
                CollidableDestroyableDamageableLayer collidableDestroyableDamageableLayer = ((CollidableDestroyableDamageableLayer)(Object)(this.list.objectArray[index]));
                collidableDestroyableDamageableLayer.onDestroyed(((DestroyedEvent)(Object)(eventObject)));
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
        DestroyedEventListenerInterface destroyedEventListenerInterface = ((DestroyedEventListenerInterface)(Object)(eventListenerInterface));
        destroyedEventListenerInterface.onDestroyed(((DestroyedEvent)(Object)(eventObject)));
        }
    }
}

