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

    public class NewWorkAreaJDialog : JDialog
    {
        public MyFrame parent;
        public Dimension dimension;
        public JTextField xSizeJTextField;
        public JTextField ySizeJTextField;
        public JTextField nameJTextField;
    

        public this(MyFrame parent, bool modal, Dimension dimension, String newName) : base(((Frame)(Object)(parent)), modal)
        {
        
        {
            this.initComponents();
            this.parent = parent;
            this.xSizeJTextField = new JTextField("12");
            this.ySizeJTextField = new JTextField("12");
            this.nameJTextField = new JTextField(newName);
            this.dimension = dimension;
            JButton submitButton = new JButton("Ok");
            submitButton.addActionListener(new NewWorkAreaJDialog_jAnon1(this));
            this.setSize(150, 100);
            this.getContentPane().setLayout(new GridLayout(5, 2));
            this.getContentPane().add(new JLabel("Please enter"));
            this.getContentPane().add(new JLabel(" the size."));
            this.getContentPane().add(new JLabel("Name:"));
            this.getContentPane().add(this.nameJTextField);
            this.getContentPane().add(new JLabel("X: "));
            this.getContentPane().add(this.xSizeJTextField);
            this.getContentPane().add(new JLabel("Y: "));
            this.getContentPane().add(this.ySizeJTextField);
            this.getContentPane().add(submitButton);
            this.show();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    

        public void disposeNewDialog()
        {
        {
            Object canvasWidth = JR.boxInteger(this.xSizeJTextField.getText());
            Object canvasHeight = JR.boxInteger(this.ySizeJTextField.getText());
            String newName = this.nameJTextField.getText();
            if (newName == null)
            {
                { JR.Throw(new GraphicsException("No Name", this, "disposeNewDialog")); return; }
            }
            WorkAreaJPanel workAreaJPanel = new WorkAreaJPanel(newName, this.dimension, JR.intValue(canvasWidth), JR.intValue(canvasHeight));
            workAreaJPanel.setLayout(new GridLayout(1, 1));
            this.parent.add(((WorkAreaJPanelInterface)(Object)(workAreaJPanel)));
            this.dispose();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            { JR.Throw(e); return; }
        }
        }
    

        public void initComponents()
        {
        this.addWindowListener(new NewWorkAreaJDialog_jAnon2(this));
        this.pack();
        }
    

        public void closeDialog(WindowEvent evt)
        {
        this.setVisible(false);
        this.dispose();
        }
    

        public static void main(String[] args)
        {
        {
            new NewWorkAreaJDialog(new MyFrame(), true, new Dimension(100, 100), "testing").show();
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
        }
        }
    }

    public class NewWorkAreaJDialog_jAnon1 : ActionListener
    {
        public NewWorkAreaJDialog jouter;

        public this(NewWorkAreaJDialog jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                    {
                        this.jouter.disposeNewDialog();
                    }
                    if (JR.jcatching)
                    {
                        JException e = (JException)(JR.jcaught);
                    }
        }
    }

    public class NewWorkAreaJDialog_jAnon2 : WindowAdapter
    {
        public NewWorkAreaJDialog jouter;

        public this(NewWorkAreaJDialog jouter) : base()
        {
            this.jouter = jouter;
        }

        public void windowClosing(WindowEvent evt)
        {
                this.jouter.closeDialog(evt);
        }
    }
}

