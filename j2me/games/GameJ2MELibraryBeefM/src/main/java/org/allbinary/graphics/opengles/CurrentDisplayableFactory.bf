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

    public class CurrentDisplayableFactory
    {
        public CommonStrings commonStrings;
        public CanvasStrings canvasStrings;
        public StringUtil stringUtil;
        public String SET_DISPLAYABLE;
        public String SET_RUNNABLE;
        public String CLEAR_RUNNABLE;
        public String SET_USED_RUNNABLE;
        public String RUNNABLE;
        public String RUNNABLE_WAS_ALREADY_IN_USE;
        public BasicArrayList DEFAULT_CHILD_NAME_LIST;
        public Displayable displayable;
        public Displayable openGlReadydisplayable;
        public GameRunnable runnable;
        public GameRunnable usedRunnable;
        public static CurrentDisplayableFactory instance;

        static this()
        {
            CurrentDisplayableFactory.instance = new CurrentDisplayableFactory();
        }

        public void jfields_CurrentDisplayableFactory()
        {
            this.commonStrings = CommonStrings.getInstance();
            this.canvasStrings = CanvasStrings.getInstance();
            this.stringUtil = StringUtil.getInstance();
            this.SET_DISPLAYABLE = "setDisplayable";
            this.SET_RUNNABLE = "setRunnable";
            this.CLEAR_RUNNABLE = "clearRunnable";
            this.SET_USED_RUNNABLE = "setUsedRunnable";
            this.RUNNABLE = "Runnable: ";
            this.RUNNABLE_WAS_ALREADY_IN_USE = "Runnable was already in use: ";
            this.DEFAULT_CHILD_NAME_LIST = new BasicArrayListD();
            this.displayable = NullDisplayable.getInstance();
            this.openGlReadydisplayable = NullDisplayable.getInstance();
            this.runnable = NullWaitGameRunnable.getInstance();
            this.usedRunnable = NullWaitGameRunnable.getInstance();
        }
    

        public static CurrentDisplayableFactory getInstance()
        {
        return CurrentDisplayableFactory.instance;
        }
    

        public this()
        {
            this.jfields_CurrentDisplayableFactory();
        this.DEFAULT_CHILD_NAME_LIST.add(this.canvasStrings.ABOUT);
        this.DEFAULT_CHILD_NAME_LIST.add(this.canvasStrings.OPTIONS);
        this.DEFAULT_CHILD_NAME_LIST.add(GameInputMappingCanvas.NAME);
        this.DEFAULT_CHILD_NAME_LIST.add(GameInputMappingInstructionsCanvas.NAME);
        this.DEFAULT_CHILD_NAME_LIST.add(HighScoresCanvas.NAME);
        }
    

        public virtual void setMyCanvas(MyCanvas displayable)
        {
        if ((this.displayable is MyCanvas))
        {
            if (displayable.hasChild(((MyCanvas)(Object)(this.displayable))))
            {
                PreLogUtil.put(JR.toString(new StringMaker().append_("Child Displayable is already set for: ").append_(this.stringUtil.toString(displayable))), this, this.SET_DISPLAYABLE);
                return;
            }
        }
        this.setDisplayable(displayable);
        }
    

        public virtual void setDisplayable(Displayable displayable)
        {
        this.displayable = displayable;
        this.setOpenGlReadydisplayable(displayable);
        }
    

        public virtual void setOpenGlReadydisplayable(Displayable openGlReadydisplayable)
        {
        this.openGlReadydisplayable = openGlReadydisplayable;
        this.update();
        }
    

        public virtual Displayable getOpenGlReadydisplayable()
        {
        return this.openGlReadydisplayable;
        }
    

        public virtual void setRunnable(GameRunnable runnable)
        {
        PreLogUtil.put(JR.toString(new StringMaker().append_(this.RUNNABLE).append_(this.stringUtil.toString(runnable))), this, this.SET_RUNNABLE);
        this.runnable = runnable;
        if (!JR.same(this.usedRunnable, this.runnable))
        {
            this.update();
        }
        else
        {
            PreLogUtil.put(JR.toString(new StringMaker().append_(this.RUNNABLE_WAS_ALREADY_IN_USE).append_(this.stringUtil.toString(runnable))), this, this.SET_RUNNABLE);
        }
        }
    

        public virtual void clearRunnable()
        {
        PreLogUtil.put(JR.toString(new StringMaker().append_(this.RUNNABLE).append_(this.stringUtil.toString(NullRunnable.getInstance()))), this, this.CLEAR_RUNNABLE);
        this.setUsedRunnable(NullWaitGameRunnable.getInstance());
        }
    

        public void update()
        {
        {
            CommonSeps commonSeps = CommonSeps.getInstance();
            Features features = Features.getInstance();
            StringMaker stringMaker = new StringMaker();
            stringMaker.append_(this.stringUtil.toString(this.openGlReadydisplayable));
            if (SWTUtil.isSWT && (!(features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL))))
            {
                PreLogUtil.put(JR.toString(stringMaker.append_(commonSeps.SPACE).append_(SWTUtil.SWT).append_(commonSeps.SPACE).append_(this.RUNNABLE).append_(this.stringUtil.toString(NullRunnable.getInstance()))), this, this.commonStrings.UPDATE);
                this.setUsedRunnable(NullWaitGameRunnable.getInstance());
            }
            else if (J2MEUtil.isHTML())
            {
                PreLogUtil.put(JR.toString(stringMaker.append_(commonSeps.SPACE).append_(GraphicsStrings.getInstance().HTML).append_(commonSeps.SPACE).append_(this.RUNNABLE).append_(this.stringUtil.toString(this.runnable))), this, this.commonStrings.UPDATE);
                this.setUsedRunnable(this.runnable);
            }
            else if ((((this.openGlReadydisplayable is DemoCanvas)) || ((this.openGlReadydisplayable is AllBinaryGameCanvas))) || features.isDefault(OpenGLFeatureFactory.getInstance().OPENGL))
            {
                PreLogUtil.put(JR.toString(stringMaker.append_(commonSeps.SPACE).append_(JR.toString(OpenGLFeatureFactory.getInstance().OPENGL)).append_(commonSeps.SPACE).append_(this.RUNNABLE).append_(this.stringUtil.toString(this.runnable))), this, this.commonStrings.UPDATE);
                this.setUsedRunnable(this.runnable);
            }
            else
            {
                PreLogUtil.put(JR.toString(stringMaker.append_(this.RUNNABLE).append_(this.stringUtil.toString(NullRunnable.getInstance()))), this, this.commonStrings.UPDATE);
                this.setUsedRunnable(NullWaitGameRunnable.getInstance());
            }
        }
        }
    

        public virtual Displayable getDisplayable()
        {
        return this.displayable;
        }
    

        public virtual GameRunnable getUsedRunnable()
        {
        return this.usedRunnable;
        }
    

        public virtual void setUsedRunnable(GameRunnable usedRunnable)
        {
        PreLogUtil.put(JR.toString(new StringMaker().append_(this.RUNNABLE).append_(this.stringUtil.toString(this.runnable)).append_(CommonSeps.getInstance().COLON_SEP).append_(this.stringUtil.toString(usedRunnable))), this, this.SET_USED_RUNNABLE);
        this.usedRunnable = usedRunnable;
        }
    }
}

