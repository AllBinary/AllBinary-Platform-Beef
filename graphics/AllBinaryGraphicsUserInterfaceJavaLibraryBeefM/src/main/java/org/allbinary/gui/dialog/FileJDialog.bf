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

    public class FileJDialog : JDialog
    {
        public LogUtil logUtil;
        public FileJDialogListenerInterface finishedListenerInterface;
        public JFileChooser jFileChooser1;

        public void jfields_FileJDialog()
        {
            this.logUtil = LogUtil.getInstance();
        }
    

        public this() : base()
        {
            this.jfields_FileJDialog();
        
        this.initComponents();
        this.getJFileChooser1().setMultiSelectionEnabled(true);
        }
    

        public this(Frame parent, bool modal) : base(parent, modal)
        {
            this.jfields_FileJDialog();
        
        this.initComponents();
        this.getJFileChooser1().setMultiSelectionEnabled(true);
        }
    

        public virtual void addFinishedListener(FileJDialogListenerInterface finishedListenerInterface)
        {
        this.finishedListenerInterface = finishedListenerInterface;
        }
    

        public void initComponents()
        {
        this.jFileChooser1 = new JFileChooser();
        this.setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE);
        this.jFileChooser1.addActionListener(new FileJDialog_jAnon1(this));
        GroupLayout layout = new GroupLayout(this.getContentPane());
        this.getContentPane().setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(org.jdesktop.layout.GroupLayout.TRAILING, layout.createSequentialGroup().addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE).add(this.jFileChooser1, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap()));
        layout.setVerticalGroup(layout.createParallelGroup(org.jdesktop.layout.GroupLayout.LEADING).add(layout.createSequentialGroup().addContainerGap().add(this.jFileChooser1, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, 357, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, JShort.MAX_VALUE)));
        this.pack();
        }
    

        public void jFileChooser1ActionPerformed(ActionEvent evt)
        {
        this.logUtil.putF(JR.cat("Starting Action Command: ", JR.str(evt.getActionCommand())), this, "ActionPerformed");
        File[] files = this.getJFileChooser1().getSelectedFiles();
        if (evt.getActionCommand() == this.getJFileChooser1().CANCEL_SELECTION)
        {
            this.setVisible(false);
        }
        if (evt.getActionCommand() == this.getJFileChooser1().APPROVE_SELECTION)
        {
            if ((files != null) && (((int32)files.Count) > 0))
            {
                this.finishedListenerInterface.onFiles(files);
            }
        }
        }
    

        public static void main(String[] args)
        {
        EventQueue.invokeLater(new FileJDialog_jAnon2());
        }
    

        public virtual JFileChooser getJFileChooser1()
        {
        return this.jFileChooser1;
        }
    

        public virtual void setJFileChooser1(JFileChooser jFileChooser1)
        {
        this.jFileChooser1 = jFileChooser1;
        }
    }

    public class FileJDialog_jAnon1 : ActionListener
    {
        public FileJDialog jouter;

        public this(FileJDialog jouter) : base()
        {
            this.jouter = jouter;
        }

        public void actionPerformed(ActionEvent evt)
        {
                this.jouter.jFileChooser1ActionPerformed(evt);
        }
    }

    public class FileJDialog_jAnon2 : ARunnable
    {

        public this() : base()
        {
        }

        public override void run()
        {
                new FileJDialog(new JFrame(), true).setVisible(true);
        }
    }
}

