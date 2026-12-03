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

    public class MyCanvasEventService
    {
        public static EventListenerList listenerList;
        public static String DELETE;
        public static String DUPLICATE;
        public static String SELECT;
        public static String ROTATE;
        public static String EXPLODE;
        public static String AUTOEXPLODE;
        public static String CENTER;

        static this()
        {
            MyCanvasEventService.listenerList = new EventListenerList();
            MyCanvasEventService.DELETE = "delete";
            MyCanvasEventService.DUPLICATE = "duplicate";
            MyCanvasEventService.SELECT = "select";
            MyCanvasEventService.ROTATE = "rotate";
            MyCanvasEventService.EXPLODE = "explode";
            MyCanvasEventService.AUTOEXPLODE = "autoExplode";
            MyCanvasEventService.CENTER = "center";
        }
    

        public this()
        {
        }
    

        public static void addListener(MyCanvasEventListener listener)
        {
        MyCanvasEventService.listenerList.add(((String)(Object)(((String)(Object)(JR.getClass(listener))))), ((EventListener)(Object)(listener)));
        }
    

        public static void removeListener(MyCanvasEventListener listener)
        {
        MyCanvasEventService.listenerList.remove(((String)(Object)(((String)(Object)(JR.getClass(listener))))), ((EventListener)(Object)(listener)));
        }
    

        public static void fire(MyCanvasEvent evt)
        {
        Object[] listeners = MyCanvasEventService.listenerList.getListenerList();
        for (int32 i = 0; i < ((int32)listeners.Count); i += 2)
        {
            if (JR.same(listeners[i], JR.getClass(listeners[i + 1])))
            {
                if (JString.compareTo(evt.getCommand(), MyCanvasEventService.DELETE) == 0)
                {
                    (((MyCanvasEventListener)(Object)(listeners[i + 1]))).delete_(evt);
                }
                else if (JString.compareTo(evt.getCommand(), MyCanvasEventService.DUPLICATE) == 0)
                {
                    (((MyCanvasEventListener)(Object)(listeners[i + 1]))).duplicate(evt);
                }
                else if (JString.compareTo(evt.getCommand(), MyCanvasEventService.SELECT) == 0)
                {
                    (((MyCanvasEventListener)(Object)(listeners[i + 1]))).select(evt);
                }
                else if (JString.compareTo(evt.getCommand(), MyCanvasEventService.ROTATE) == 0)
                {
                    (((MyCanvasEventListener)(Object)(listeners[i + 1]))).rotate(evt);
                }
                else if (JString.compareTo(evt.getCommand(), MyCanvasEventService.EXPLODE) == 0)
                {
                    (((MyCanvasEventListener)(Object)(listeners[i + 1]))).explode(evt);
                }
                else if (JString.compareTo(evt.getCommand(), MyCanvasEventService.AUTOEXPLODE) == 0)
                {
                    (((MyCanvasEventListener)(Object)(listeners[i + 1]))).autoExplode(evt);
                }
                else if (JString.compareTo(evt.getCommand(), MyCanvasEventService.CENTER) == 0)
                {
                    (((MyCanvasEventListener)(Object)(listeners[i + 1]))).center(evt);
                }
            }
        }
        }
    }
}

