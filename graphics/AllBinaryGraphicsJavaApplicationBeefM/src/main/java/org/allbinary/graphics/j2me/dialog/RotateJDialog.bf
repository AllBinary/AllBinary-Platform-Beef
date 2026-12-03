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

    public class RotateJDialog : JDialog
    {
        public LogUtil logUtil;
        public HashMap hashMap;
        public JTextField angleIncrementJTextField;
        public JButton jButton1;
        public JLabel jLabel1;
        public JLabel jLabel2;
        public JPanel jPanel1;
        public JTextField totalRotationJTextField;

        public void jfields_RotateJDialog()
        {
            this.logUtil = LogUtil.getInstance();
            this.hashMap = StdUtil.getInstance().createHashMap();
        }
    

        public this(Frame parent, bool modal) : base(parent, modal)
        {
            this.jfields_RotateJDialog();
        
        this.initComponents();
        }
    

        public void initComponents()
        {
        this.angleIncrementJTextField = new JTextField();
        this.jLabel1 = new JLabel();
        this.totalRotationJTextField = new JTextField();
        this.jLabel2 = new JLabel();
        this.jPanel1 = new JPanel();
        this.jButton1 = new JButton();
        this.setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE);
        this.angleIncrementJTextField.setText("36");
        this.jLabel1.setText("Angle Increment:");
        this.totalRotationJTextField.setText("360");
        this.jLabel2.setText("Total Angular Rotation:");
        this.jButton1.setText("OK");
        this.jButton1.addActionListener(new RotateJDialog_jAnon1(this));
        GroupLayout jPanel1Layout = new GroupLayout(this.jPanel1);
        this.jPanel1.setLayout(jPanel1Layout);
        jPanel1Layout.setHorizontalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(jPanel1Layout.createSequentialGroup().addGap(62, 62, 62).addComponent(this.jButton1).addContainerGap(62, JShort.MAX_VALUE)));
        jPanel1Layout.setVerticalGroup(jPanel1Layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jButton1));
        GroupLayout layout = new GroupLayout(this.getContentPane());
        this.getContentPane().setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.TRAILING).addComponent(this.jLabel1).addComponent(this.jLabel2)).addPreferredGap(LayoutStyle.ComponentPlacement.UNRELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.totalRotationJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 31, JShort.MAX_VALUE).addComponent(this.angleIncrementJTextField, GroupLayout.Alignment.TRAILING, GroupLayout.PREFERRED_SIZE, 31, GroupLayout.PREFERRED_SIZE)).addContainerGap()).addComponent(this.jPanel1, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.angleIncrementJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel1)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.totalRotationJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel2)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED, 16, JShort.MAX_VALUE).addComponent(this.jPanel1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addContainerGap()));
        this.pack();
        }
    

        public void jButton1ActionPerformed(ActionEvent evt)
        {
        {
            this.hashMap.put(JInteger.valueOf(0), JInteger.valueOf(this.angleIncrementJTextField.getText()));
            this.hashMap.put(JInteger.valueOf(1), JInteger.valueOf(this.totalRotationJTextField.getText()));
            (((HashMapJDialogListenerInterface)(Object)(this.getParent()))).onHashMap(this.hashMap);
            this.setVisible(false);
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            CommonStrings commonStrings = CommonStrings.getInstance();
            this.logUtil.putF(commonStrings.EXCEPTION, this, "jButton1ActionPerformed");
        }
        }
    

        public static void main(String[] args)
        {
        EventQueue.invokeLater(new RotateJDialog_jAnon2());
        }
    }

    public class RotateJDialog_jAnon1 : ActionListener
    {
        public RotateJDialog jouter;

        public this(RotateJDialog jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.jButton1ActionPerformed(evt);
        }
    }

    public class RotateJDialog_jAnon2 : ARunnable
    {

        public this() : base()
        {
        }

        public override void run()
        {
                RotateJDialog dialog = new RotateJDialog(new JFrame(), true);
                dialog.addWindowListener(new RotateJDialog_jAnon3(this));
                dialog.setVisible(true);
        }
    }

    public class RotateJDialog_jAnon3 : WindowAdapter
    {
        public RotateJDialog_jAnon2 jouter;

        public this(RotateJDialog_jAnon2 jouter) : base()
        {
            this.jouter = jouter;
        }

        public void windowClosing(WindowEvent e)
        {
                        JSystem.exit(0);
        }
    }
}

