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

    public class ImageAnalysisResultsJPanel : JPanel
    {
        public JTextField avgBlueJTextField;
        public JTextField avgGreenJTextField;
        public JTextField avgRedJTextField;
        public JComboBox jComboBox1;
        public JLabel jLabel1;
        public JLabel jLabel10;
        public JLabel jLabel11;
        public JLabel jLabel12;
        public JLabel jLabel13;
        public JLabel jLabel2;
        public JLabel jLabel3;
        public JLabel jLabel4;
        public JLabel jLabel5;
        public JLabel jLabel6;
        public JLabel jLabel7;
        public JLabel jLabel8;
        public JLabel jLabel9;
        public JTextField matchingPixelsJTextField;
        public JTextField maxBlueJTextField;
        public JTextField maxGreenJTextField;
        public JTextField maxRedJTextField;
        public JTextField minBlueJTextField;
        public JTextField minGreenJTextField;
        public JTextField minRedJTextField;
        public JTextField percentMatchingJTextField;
        public JTextField totalPixelsJTextField;
    

        public this(ImageAnalysisResults[] imageAnalysisResultsArray)
        {
        this.initComponents();
        ImageAnalysisResults imageAnalysisResults = imageAnalysisResultsArray[0];
        this.updateImageColorRangeResults(imageAnalysisResults);
        }
    

        public void initComponents()
        {
        this.jLabel1 = new JLabel();
        this.jLabel2 = new JLabel();
        this.jLabel3 = new JLabel();
        this.percentMatchingJTextField = new JTextField();
        this.totalPixelsJTextField = new JTextField();
        this.matchingPixelsJTextField = new JTextField();
        this.jComboBox1 = new JComboBox();
        this.jLabel4 = new JLabel();
        this.jLabel5 = new JLabel();
        this.jLabel6 = new JLabel();
        this.jLabel7 = new JLabel();
        this.avgRedJTextField = new JTextField();
        this.avgGreenJTextField = new JTextField();
        this.avgBlueJTextField = new JTextField();
        this.minGreenJTextField = new JTextField();
        this.jLabel8 = new JLabel();
        this.jLabel9 = new JLabel();
        this.jLabel10 = new JLabel();
        this.minRedJTextField = new JTextField();
        this.minBlueJTextField = new JTextField();
        this.jLabel11 = new JLabel();
        this.jLabel12 = new JLabel();
        this.jLabel13 = new JLabel();
        this.maxRedJTextField = new JTextField();
        this.maxGreenJTextField = new JTextField();
        this.maxBlueJTextField = new JTextField();
        this.jLabel1.setText("Matching Pixels:");
        this.jLabel2.setText("Total Pixels:");
        this.jLabel3.setText("Percent Matching:");
        this.percentMatchingJTextField.setEditable(false);
        this.totalPixelsJTextField.setEditable(false);
        this.matchingPixelsJTextField.setEditable(false);
        this.jComboBox1.setModel(new DefaultComboBoxModel(new String[] (CommonPhoneStrings.getInstance().ONE)));
        this.jComboBox1.setEnabled(false);
        this.jLabel4.setText("Image:");
        this.jLabel5.setText("Average Red:");
        this.jLabel6.setText("Average Green:");
        this.jLabel7.setText("Average Blue:");
        this.avgRedJTextField.setEditable(false);
        this.avgGreenJTextField.setEditable(false);
        this.avgBlueJTextField.setEditable(false);
        this.minGreenJTextField.setEditable(false);
        this.jLabel8.setText("Min Red:");
        this.jLabel9.setText("Min Green:");
        this.jLabel10.setText("Min Blue:");
        this.minRedJTextField.setEditable(false);
        this.minBlueJTextField.setEditable(false);
        this.jLabel11.setText("Max Red:");
        this.jLabel12.setText("Max Green:");
        this.jLabel13.setText("Max Blue:");
        this.maxRedJTextField.setEditable(false);
        this.maxGreenJTextField.setEditable(false);
        this.maxBlueJTextField.setEditable(false);
        GroupLayout layout = new GroupLayout(this);
        this.setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addContainerGap().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel3).addComponent(this.jLabel2).addComponent(this.jLabel1).addComponent(this.jLabel5).addComponent(this.jLabel6).addComponent(this.jLabel7).addComponent(this.jLabel4)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jComboBox1, GroupLayout.PREFERRED_SIZE, 81, GroupLayout.PREFERRED_SIZE).addComponent(this.avgBlueJTextField, GroupLayout.DEFAULT_SIZE, 81, JShort.MAX_VALUE).addComponent(this.avgGreenJTextField, GroupLayout.DEFAULT_SIZE, 81, JShort.MAX_VALUE).addComponent(this.avgRedJTextField, GroupLayout.DEFAULT_SIZE, 81, JShort.MAX_VALUE).addComponent(this.totalPixelsJTextField, GroupLayout.DEFAULT_SIZE, 81, JShort.MAX_VALUE).addComponent(this.percentMatchingJTextField, GroupLayout.DEFAULT_SIZE, 81, JShort.MAX_VALUE).addComponent(this.matchingPixelsJTextField, GroupLayout.DEFAULT_SIZE, 81, JShort.MAX_VALUE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.jLabel12).addComponent(this.jLabel13).addComponent(this.jLabel8).addComponent(this.jLabel9).addComponent(this.jLabel10).addComponent(this.jLabel11)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addComponent(this.minRedJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(this.maxGreenJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(this.minGreenJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(this.minBlueJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(this.maxRedJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent(this.maxBlueJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)).addContainerGap(18, JShort.MAX_VALUE)));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel4).addComponent(this.jComboBox1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel1).addComponent(this.matchingPixelsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel8).addComponent(this.minRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel2).addComponent(this.totalPixelsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel9).addComponent(this.minGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel3).addComponent(this.percentMatchingJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel10).addComponent(this.minBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel5).addComponent(this.avgRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel11).addComponent(this.maxRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel6).addComponent(this.avgGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.maxGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel12)).addPreferredGap(LayoutStyle.ComponentPlacement.RELATED).addGroup(layout.createParallelGroup(GroupLayout.Alignment.BASELINE).addComponent(this.jLabel7).addComponent(this.avgBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent(this.jLabel13).addComponent(this.maxBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))));
        }
    

        public void updateImageColorRangeResults(ImageAnalysisResults imageAnalysisResults)
        {
        ImageColorRangeResults imageColorRangeResults = imageAnalysisResults.getImageColorRangeResults();
        this.matchingPixelsJTextField.setText(JR.toString(JR.boxLong(imageColorRangeResults.getMatchingPixelsChecked())));
        this.totalPixelsJTextField.setText(JR.toString(JR.boxLong(imageColorRangeResults.getTotalPixelsChecked())));
        this.percentMatchingJTextField.setText(JR.toString(JR.boxFloat(imageColorRangeResults.getPercent())));
        ImageColorResults imageColorResults = imageAnalysisResults.getImageColorResults();
        this.avgRedJTextField.setText(JR.toString(JR.boxFloat(imageColorResults.getColorAverage().getAvgRed())));
        this.avgGreenJTextField.setText(JR.toString(JR.boxFloat(imageColorResults.getColorAverage().getAvgGreen())));
        this.avgBlueJTextField.setText(JR.toString(JR.boxFloat(imageColorResults.getColorAverage().getAvgBlue())));
        this.minRedJTextField.setText(JR.toString(JR.boxLong(imageColorResults.getColorRange().getMinRed())));
        this.minGreenJTextField.setText(JR.toString(JR.boxLong(imageColorResults.getColorRange().getMinGreen())));
        this.minBlueJTextField.setText(JR.toString(JR.boxLong(imageColorResults.getColorRange().getMinBlue())));
        this.maxRedJTextField.setText(JR.toString(JR.boxLong(imageColorResults.getColorRange().getMaxRed())));
        this.maxGreenJTextField.setText(JR.toString(JR.boxLong(imageColorResults.getColorRange().getMaxGreen())));
        this.maxBlueJTextField.setText(JR.toString(JR.boxLong(imageColorResults.getColorRange().getMaxBlue())));
        }
    }
}

