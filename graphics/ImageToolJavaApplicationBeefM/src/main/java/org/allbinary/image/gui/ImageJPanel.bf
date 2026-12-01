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

    public class ImageJPanel : JPanel
    {
        public LogUtil logUtil;
        public CommonStrings commonStrings;
        public CanvasStrings canvasStrings;
        public bool isDrawn;
        public BufferedImage bufferedImage;

        public void jfields_ImageJPanel()
        {
            this.logUtil = LogUtil.getInstance();
            this.commonStrings = CommonStrings.getInstance();
            this.canvasStrings = CanvasStrings.getInstance();
            this.isDrawn = false;
        }
    

        public this(BufferedImage bufferedImage)
        {
            this.jfields_ImageJPanel();
        this.initComponents();
        this.bufferedImage = bufferedImage;
        this.setSize(this.bufferedImage.getWidth(null), this.bufferedImage.getHeight(null));
        }
    

        public virtual void paint(Graphics graphics)
        {
        if (!(this.isDrawn))
        {
            this.logUtil.putF(this.commonStrings.START, this, this.canvasStrings.PAINT);
            graphics.drawImage(this.bufferedImage, 0, 0, this.bufferedImage.getWidth(null), this.bufferedImage.getHeight(null), null);
            this.isDrawn = true;
        }
        }
    

        public void initComponents()
        {
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 400, JShort.MAX_VALUE));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGap(0, 300, JShort.MAX_VALUE));
        }
    }
}

