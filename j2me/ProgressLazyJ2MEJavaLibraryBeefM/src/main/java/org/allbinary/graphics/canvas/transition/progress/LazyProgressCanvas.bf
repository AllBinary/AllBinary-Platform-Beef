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

    public class LazyProgressCanvas : ProgressCanvas
    {
    

        public this(String title, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor) : base(title, backgroundBasicColor, foregroundBasicColor)
        {
        
        }
    

        public override void start()
        {
        base.start();
        this.hasPainted = false;
        }
    

        public override void end()
        {
        {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
            this.endActual();
            this.paintable = this.GAUGE_PAINTABLE;
            ImageCacheFactory.getInstance().runTask();
            ImageCacheFactory.getInstance().progressEnded();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME);
        }
        }
    

        public override void inGame()
        {
        this.inGameProcessor = Processor.getInstance();
        }
    

        public override void endFromInitialLazyLoadingComplete()
        {
        base.endFromInitialLazyLoadingComplete();
        this.paintable = NullPaintable.getInstance();
        }
    

        public override void endIfPaintedSinceStart()
        {
        if ((JR.same(this.paintable, this.GAUGE_PAINTABLE)) && this.hasPainted)
        {
            this.endFromInitialLazyLoadingComplete();
        }
        }
    }
}

