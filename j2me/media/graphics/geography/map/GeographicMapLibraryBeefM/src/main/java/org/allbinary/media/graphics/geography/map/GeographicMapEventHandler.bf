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

    public class GeographicMapEventHandler : BasicEventHandler
    {
        public BasicArrayList list;
        public static GeographicMapEventHandler instance;

        static this()
        {
            GeographicMapEventHandler.instance = new GeographicMapEventHandler();
        }

        public void jfields_GeographicMapEventHandler()
        {
            this.list = new BasicArrayListD();
        }
    

        public static GeographicMapEventHandler getInstance()
        {
        return GeographicMapEventHandler.instance;
        }
    

        public this()
        {
            this.jfields_GeographicMapEventHandler();
        }
    

        public virtual void addListener(AllBinaryGameLayer gameLayer)
        {
        if (!(this.list.contains(gameLayer)))
        {
            this.list.add(gameLayer);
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
    

        public virtual void fireEvent()
        {
        for (int32 index = this.list.size(); (--index) >= 0; )
        {
            {
                AllBinaryGameLayer gameLayer = ((AllBinaryGameLayer)(Object)(this.list.get(index)));
                gameLayer.move();
            }
            if (JR.jcatching)
            {
                JException e = (JException)(JR.jcaught);
                this.logUtil.put(this.commonStrings.EXCEPTION, this, EventStrings.getInstance().FIRE_EVENT, e);
            }
        }
        }
    }
}

