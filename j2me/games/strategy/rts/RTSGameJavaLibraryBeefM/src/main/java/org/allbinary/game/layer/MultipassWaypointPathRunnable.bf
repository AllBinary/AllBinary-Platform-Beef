// Generated Code Do Not Modify
// 
// AllBinary Open License Version 1 
// Copyright (c) 2003 AllBinary 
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

    public class MultipassWaypointPathRunnable : WaypointPathRunnableBase
    {
        public LogUtil logUtil;
        public BasicArrayListUtil basicArrayListUtil;
        public MultipassState multipassState;
        public bool done;
        public BasicArrayList list;
        public Object pathFindingInfo;
        public Runnable FIRST_RUNNABLE;
        public Runnable SECOND_RUNNABLE;
        public Runnable END_RUNNABLE;
        public Runnable ALREADY_ENDED_RUNNABLE;
        public Runnable currentPassRunnable;

        public void jfields_MultipassWaypointPathRunnable()
        {
            this.logUtil = LogUtil.getInstance();
            this.basicArrayListUtil = BasicArrayListUtil.getInstance();
            this.multipassState = new MultipassState();
            this.done = false;
            this.list = this.basicArrayListUtil.getImmutableInstance();
            this.pathFindingInfo = NullUtil.getInstance().NULL_OBJECT;
            this.FIRST_RUNNABLE = new FirstRunnable(this);
            this.SECOND_RUNNABLE = new SecondRunnable(this);
            this.END_RUNNABLE = new EndRunnable(this);
            this.ALREADY_ENDED_RUNNABLE = new MultipassWaypointPathRunnable_jAnon1(this);
            this.currentPassRunnable = this.FIRST_RUNNABLE;
        }
    

        public this()
        {
            this.jfields_MultipassWaypointPathRunnable();
        }
    

        public override void setRunning(bool isRunning)
        {
        this.runningP = isRunning;
        if (this.runningP)
        {
            this.reset();
            this.done = false;
        }
        }
    

        public override void run()
        {
        LogUtil logUtil = LogUtil.getInstance();
        {
            this.currentPassRunnable.run();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
        }
        }
    

        public void reset2()
        {
        this.multipassState.step = 0;
        this.multipassState.iteration = 0;
        this.multipassState.iteration2 = 0;
        this.pathFindingInfo = NullUtil.getInstance().NULL_OBJECT;
        }
    

        public void finish()
        {
        this.reset2();
        this.currentPassRunnable = this.ALREADY_ENDED_RUNNABLE;
        this.done = true;
        }
    

        public override bool isDone()
        {
        return this.done;
        }
    

        public override void reset()
        {
        this.reset2();
        this.currentPassRunnable = this.FIRST_RUNNABLE;
        this.done = false;
        }
    

        public void processFirstRunnable()
        {
        {
            this.pathFindingLayer.getWaypointRunnableLogHelper().start(this.pathFindingLayer);
            this.reset2();
            GeographicMapCellPosition geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition();
            if (geographicMapCellPosition == null)
            {
                { JR.Throw(new JException("Should never be running here")); return; }
            }
            this.pathFindingInfo = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathFindingInfo(geographicMapCellPosition);
            PathFindingInfo localPathFindingInfo = ((PathFindingInfo)(Object)(this.pathFindingInfo));
            this.list = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState);
            if (!JR.same(this.list, this.basicArrayListUtil.getImmutableInstance()))
            {
                this.END_RUNNABLE.run();
            }
            else
            {
                this.currentPassRunnable = this.SECOND_RUNNABLE;
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            this.finish();
        }
        }
    

        public void processSecondRunnable()
        {
        {
            GeographicMapCellPosition geographicMapCellPosition = this.pathFindingLayer.getCurrentGeographicMapCellPosition();
            PathFindingInfo localPathFindingInfo = ((PathFindingInfo)(Object)(this.pathFindingInfo));
            this.list = this.targetPathFindingLayer.getWaypointBehavior().getWaypoint().getPathsList(geographicMapCellPosition, localPathFindingInfo, this.multipassState);
            if (!JR.same(this.list, this.basicArrayListUtil.getImmutableInstance()))
            {
                this.END_RUNNABLE.run();
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
            this.finish();
        }
        }
    

        public void processEndRunnable()
        {
        {
            WaypointBehaviorBase waypointBehavior = this.pathFindingLayer.getWaypointBehavior();
            waypointBehavior.setWaypointPathsList(this.list);
            this.pathFindingLayer.getWaypointRunnableLogHelper().end(this.pathFindingLayer);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
            this.setRunning(false);
        }
        this.finish();
        }
    }

    public class FirstRunnable : ARunnable
    {
        public MultipassWaypointPathRunnable multipassWaypointPathRunnable;
        

        public this(MultipassWaypointPathRunnable multipassWaypointPathRunnable)
        {
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
        }
        

        public override void run()
        {
            this.multipassWaypointPathRunnable.processFirstRunnable();
        }
    }

    public class SecondRunnable : ARunnable
    {
        public MultipassWaypointPathRunnable multipassWaypointPathRunnable;
        

        public this(MultipassWaypointPathRunnable multipassWaypointPathRunnable)
        {
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
        }
        

        public override void run()
        {
            this.multipassWaypointPathRunnable.processSecondRunnable();
        }
    }

    public class EndRunnable : ARunnable
    {
        public MultipassWaypointPathRunnable multipassWaypointPathRunnable;
        

        public this(MultipassWaypointPathRunnable multipassWaypointPathRunnable)
        {
            this.multipassWaypointPathRunnable = multipassWaypointPathRunnable;
        }
        

        public override void run()
        {
            this.multipassWaypointPathRunnable.processEndRunnable();
        }
    }

    public class MultipassWaypointPathRunnable_jAnon1 : ARunnable
    {
        public MultipassWaypointPathRunnable jouter;

        public this(MultipassWaypointPathRunnable jouter) : base()
        {
            this.jouter = jouter;
        }

        public override void run()
        {
            { JR.Throw(new JRuntimeException()); return; }
        }
    }
}

