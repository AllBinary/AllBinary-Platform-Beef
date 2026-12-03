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

    public class MyGraphicItemEventService
    {
        public static EventListenerList listenerList;
        public static String DELETE;
        public static String DESELECT;
        public static String SELECT;
        public static String DUPLICATE;
        public static String ROTATE;

        static this()
        {
            MyGraphicItemEventService.listenerList = new EventListenerList();
            MyGraphicItemEventService.DELETE = "delete";
            MyGraphicItemEventService.DESELECT = "deselect";
            MyGraphicItemEventService.SELECT = "select";
            MyGraphicItemEventService.DUPLICATE = "duplicate";
            MyGraphicItemEventService.ROTATE = "rotate";
        }
    

        public this()
        {
        }
    

        public static void addListener(MyGraphicItemEventListener listener)
        {
        MyGraphicItemEventService.listenerList.add(((String)(Object)(((String)(Object)(JR.getClass(listener))))), ((EventListener)(Object)(listener)));
        }
    

        public static void removeListener(MyGraphicItemEventListener listener)
        {
        MyGraphicItemEventService.listenerList.remove(((String)(Object)(((String)(Object)(JR.getClass(listener))))), ((EventListener)(Object)(listener)));
        }
    

        public static void fire(MyGraphicItemEvent evt)
        {
        Object[] listeners = MyGraphicItemEventService.listenerList.getListenerList();
        for (int32 i = 0; i < ((int32)listeners.Count); i += 2)
        {
            if (JR.same(listeners[i], JR.getClass(listeners[i + 1])))
            {
                if (JString.compareTo(evt.getCommand(), MyGraphicItemEventService.SELECT) == 0)
                {
                    (((MyGraphicItemEventListener)(Object)(listeners[i + 1]))).highlight(evt);
                }
                else if (JString.compareTo(evt.getCommand(), MyGraphicItemEventService.DESELECT) == 0)
                {
                    (((MyGraphicItemEventListener)(Object)(listeners[i + 1]))).deselect(evt);
                }
                else if (JString.compareTo(evt.getCommand(), MyGraphicItemEventService.DELETE) == 0)
                {
                    (((MyGraphicItemEventListener)(Object)(listeners[i + 1]))).delete_(evt);
                }
                else if (JString.compareTo(evt.getCommand(), MyGraphicItemEventService.DUPLICATE) == 0)
                {
                    (((MyGraphicItemEventListener)(Object)(listeners[i + 1]))).duplicate(evt);
                }
                else if (JString.compareTo(evt.getCommand(), MyGraphicItemEventService.ROTATE) == 0)
                {
                    (((MyGraphicItemEventListener)(Object)(listeners[i + 1]))).rotate(evt);
                }
            }
        }
        }
    }
}

