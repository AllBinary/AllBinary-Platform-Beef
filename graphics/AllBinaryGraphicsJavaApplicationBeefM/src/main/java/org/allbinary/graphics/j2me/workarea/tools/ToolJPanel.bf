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

    public class ToolJPanel : JPanel
    {
        public JButton arcJButton;
        public JButton charJButton;
        public JList colorJList;
        public JPanel colorJPanel;
        public JButton dottedArcJButton;
        public JButton dottedFillArcJButton;
        public JButton dottedFillRectJButton;
        public JButton dottedFillRountRectJButton;
        public JButton dottedLineJButton;
        public JButton dottedRectButton;
        public JButton fillArcJButton;
        public JButton fillRectJButton;
        public JButton fillRoundRectJButton;
        public JButton imageJButton;
        public JButton lineJButton;
        public JButton rectJButton;
        public JButton roundRectJButton;
        public JButton stringJButton;
    

        public this()
        {
        this.initComponents();
        }
    

        public void initComponents()
        {
        this.lineJButton = new JButton();
        this.rectJButton = new JButton();
        this.arcJButton = new JButton();
        this.stringJButton = new JButton();
        this.charJButton = new JButton();
        this.roundRectJButton = new JButton();
        this.imageJButton = new JButton();
        this.fillArcJButton = new JButton();
        this.fillRectJButton = new JButton();
        this.fillRoundRectJButton = new JButton();
        this.dottedLineJButton = new JButton();
        this.dottedRectButton = new JButton();
        this.dottedArcJButton = new JButton();
        this.dottedFillRectJButton = new JButton();
        this.dottedFillArcJButton = new JButton();
        this.dottedFillRountRectJButton = new JButton();
        this.colorJPanel = new JPanel();
        this.colorJList = new JList();
        this.setLayout(new GridLayout(17, 1));
        this.lineJButton.setFont(new Font("Dialog", 0, 10));
        this.lineJButton.setText(LinesGraphicItem.getStaticName());
        this.lineJButton.addMouseListener(new ToolJPanel_jAnon1(this));
        this.add(this.lineJButton);
        this.rectJButton.setFont(new Font("Dialog", 0, 10));
        this.rectJButton.setText("Rect");
        this.rectJButton.addMouseListener(new ToolJPanel_jAnon2(this));
        this.add(this.rectJButton);
        this.arcJButton.setFont(new Font("Dialog", 0, 10));
        this.arcJButton.setText("Arc");
        this.arcJButton.addMouseListener(new ToolJPanel_jAnon3(this));
        this.add(this.arcJButton);
        this.stringJButton.setFont(new Font("Dialog", 0, 10));
        this.stringJButton.setText("String");
        this.stringJButton.addMouseListener(new ToolJPanel_jAnon4(this));
        this.add(this.stringJButton);
        this.charJButton.setFont(new Font("Dialog", 0, 10));
        this.charJButton.setText("Char");
        this.charJButton.addMouseListener(new ToolJPanel_jAnon5(this));
        this.add(this.charJButton);
        this.roundRectJButton.setFont(new Font("Dialog", 0, 10));
        this.roundRectJButton.setText("Round Rect");
        this.roundRectJButton.addMouseListener(new ToolJPanel_jAnon6(this));
        this.add(this.roundRectJButton);
        this.imageJButton.setFont(new Font("Dialog", 0, 10));
        this.imageJButton.setText("Image");
        this.imageJButton.addMouseListener(new ToolJPanel_jAnon7(this));
        this.add(this.imageJButton);
        this.fillArcJButton.setFont(new Font("Dialog", 0, 10));
        this.fillArcJButton.setText("Fill Arc");
        this.fillArcJButton.addMouseListener(new ToolJPanel_jAnon8(this));
        this.add(this.fillArcJButton);
        this.fillRectJButton.setFont(new Font("Dialog", 0, 10));
        this.fillRectJButton.setText("Fill Rect");
        this.fillRectJButton.addMouseListener(new ToolJPanel_jAnon9(this));
        this.add(this.fillRectJButton);
        this.fillRoundRectJButton.setFont(new Font("Dialog", 0, 10));
        this.fillRoundRectJButton.setText("Fill Rnd Rect");
        this.fillRoundRectJButton.addMouseListener(new ToolJPanel_jAnon10(this));
        this.add(this.fillRoundRectJButton);
        this.dottedLineJButton.setFont(new Font("Dialog", 0, 10));
        this.dottedLineJButton.setText("Dot Line");
        this.dottedLineJButton.addMouseListener(new ToolJPanel_jAnon11(this));
        this.add(this.dottedLineJButton);
        this.dottedRectButton.setFont(new Font("Dialog", 0, 10));
        this.dottedRectButton.setText("Dot Rect");
        this.dottedRectButton.addMouseListener(new ToolJPanel_jAnon12(this));
        this.add(this.dottedRectButton);
        this.dottedArcJButton.setFont(new Font("Dialog", 0, 10));
        this.dottedArcJButton.setText("Dot Arc");
        this.dottedArcJButton.addMouseListener(new ToolJPanel_jAnon13(this));
        this.add(this.dottedArcJButton);
        this.dottedFillRectJButton.setFont(new Font("Dialog", 0, 10));
        this.dottedFillRectJButton.setText("Dot Fill Rect");
        this.dottedFillRectJButton.addMouseListener(new ToolJPanel_jAnon14(this));
        this.add(this.dottedFillRectJButton);
        this.dottedFillArcJButton.setFont(new Font("Dialog", 0, 10));
        this.dottedFillArcJButton.setText("Dot Fill Arc");
        this.dottedFillArcJButton.addMouseListener(new ToolJPanel_jAnon15(this));
        this.add(this.dottedFillArcJButton);
        this.dottedFillRountRectJButton.setFont(new Font("Dialog", 0, 10));
        this.dottedFillRountRectJButton.setText("Dot Fill Rnd Rect");
        this.dottedFillRountRectJButton.addMouseListener(new ToolJPanel_jAnon16(this));
        this.add(this.dottedFillRountRectJButton);
        this.colorJPanel.setLayout(new GridLayout(1, 1));
        this.colorJPanel.add(this.colorJList);
        this.add(this.colorJPanel);
        }
    

        public void dottedFillRountRectJButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.dottedFillRountRectJButton.getText());
        }
    

        public void dottedFillArcJButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.dottedFillArcJButton.getText());
        }
    

        public void dottedFillRectJButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.dottedFillRectJButton.getText());
        }
    

        public void dottedArcJButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.dottedArcJButton.getText());
        }
    

        public void dottedRectButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.dottedRectButton.getText());
        }
    

        public void dottedLineJButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.dottedLineJButton.getText());
        }
    

        public void fillRoundRectJButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.fillRoundRectJButton.getText());
        }
    

        public void fillRectJButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.fillRectJButton.getText());
        }
    

        public void fillArcJButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.fillArcJButton.getText());
        }
    

        public void imageJButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.imageJButton.getText());
        }
    

        public void roundRectJButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.roundRectJButton.getText());
        }
    

        public void charJButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.charJButton.getText());
        }
    

        public void stringJButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.stringJButton.getText());
        }
    

        public void arcJButtonMousePressed(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.arcJButton.getText());
        }
    

        public void rectJButtonMouseClicked(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.rectJButton.getText());
        }
    

        public void lineJButtonMouseClicked(MouseEvent evt)
        {
        ToolFactory.getInstance().setSelectedTool(this.lineJButton.getText());
        }
    }

    public class ToolJPanel_jAnon1 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mouseClicked(MouseEvent evt)
        {
                this.jouter.lineJButtonMouseClicked(evt);
        }
    }

    public class ToolJPanel_jAnon2 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mouseClicked(MouseEvent evt)
        {
                this.jouter.rectJButtonMouseClicked(evt);
        }
    }

    public class ToolJPanel_jAnon3 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.arcJButtonMousePressed(evt);
        }
    }

    public class ToolJPanel_jAnon4 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.stringJButtonMousePressed(evt);
        }
    }

    public class ToolJPanel_jAnon5 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.charJButtonMousePressed(evt);
        }
    }

    public class ToolJPanel_jAnon6 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.roundRectJButtonMousePressed(evt);
        }
    }

    public class ToolJPanel_jAnon7 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.imageJButtonMousePressed(evt);
        }
    }

    public class ToolJPanel_jAnon8 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.fillArcJButtonMousePressed(evt);
        }
    }

    public class ToolJPanel_jAnon9 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.fillRectJButtonMousePressed(evt);
        }
    }

    public class ToolJPanel_jAnon10 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.fillRoundRectJButtonMousePressed(evt);
        }
    }

    public class ToolJPanel_jAnon11 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.dottedLineJButtonMousePressed(evt);
        }
    }

    public class ToolJPanel_jAnon12 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.dottedRectButtonMousePressed(evt);
        }
    }

    public class ToolJPanel_jAnon13 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.dottedArcJButtonMousePressed(evt);
        }
    }

    public class ToolJPanel_jAnon14 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.dottedFillRectJButtonMousePressed(evt);
        }
    }

    public class ToolJPanel_jAnon15 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.dottedFillArcJButtonMousePressed(evt);
        }
    }

    public class ToolJPanel_jAnon16 : MouseAdapter
    {
        public ToolJPanel jouter;

        public this(ToolJPanel jouter) : base()
        {
            this.jouter = jouter;
        }

        public void mousePressed(MouseEvent evt)
        {
                this.jouter.dottedFillRountRectJButtonMousePressed(evt);
        }
    }
}

