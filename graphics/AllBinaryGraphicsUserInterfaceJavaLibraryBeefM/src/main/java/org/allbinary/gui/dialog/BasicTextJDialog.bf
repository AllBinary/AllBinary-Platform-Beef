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

    public class BasicTextJDialog : JDialog
    {
        public CloseJDialogListenerInterface closeListenerInterface;
        public JButton jButton1;
        public JLabel textJLabel;
    

        public this(Frame parent, bool modal, String text) : base(parent, modal)
        {
        
        this.initComponents();
        this.setText(text);
        }
    

        public virtual void setText(String text)
        {
        this.textJLabel.setText(text);
        }
    

        public virtual void addCloseListener(CloseJDialogListenerInterface closeListenerInterface)
        {
        this.closeListenerInterface = closeListenerInterface;
        }
    

        public this(String text)
        {
        this.initComponents();
        this.textJLabel.setText(text);
        }
    

        public void initComponents()
        {
        this.jButton1 = new JButton();
        this.textJLabel = new JLabel();
        this.setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE);
        this.jButton1.setText("OK");
        this.jButton1.addActionListener(new BasicTextJDialog_jAnon1(this));
        this.textJLabel.setText("No Text Set");
        GroupLayout layout = new GroupLayout(this.getContentPane());
        this.getContentPane().setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGap(80, 80, 80).addComponent(this.jButton1)).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(this.textJLabel, GroupLayout.DEFAULT_SIZE, 184, JShort.MAX_VALUE))).addContainerGap()));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGap(20, 20, 20).addComponent(this.textJLabel, GroupLayout.PREFERRED_SIZE, 20, GroupLayout.PREFERRED_SIZE).addGap(30, 30, 30).addComponent(this.jButton1)));
        this.pack();
        }
    

        public void jButton1ActionPerformed(ActionEvent evt)
        {
        this.setVisible(false);
        if (this.closeListenerInterface != null)
        {
            this.closeListenerInterface.onClose();
        }
        }
    

        public static void main(String[] args)
        {
        EventQueue.invokeLater(new BasicTextJDialog_jAnon2());
        }
    }

    public class BasicTextJDialog_jAnon1 : ActionListener
    {
        public BasicTextJDialog jouter;

        public this(BasicTextJDialog jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.jButton1ActionPerformed(evt);
        }
    }

    public class BasicTextJDialog_jAnon2 : ARunnable
    {

        public this() : base()
        {
        }

        public override void run()
        {
                new BasicTextJDialog(new JFrame(), true, "Test").setVisible(true);
        }
    }
}

