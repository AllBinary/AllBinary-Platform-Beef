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

    public interface GraphicItemInterface
    {
        String getName();
        void setColor(Color color);
        MutableTreeNode getTreeNode();
        Points getPointsInterface();
        void setPointsInterface(Points points);
        bool isValid();
        bool isActive();
        void deactivate();
        void activate();
        void setFulcrumPoint(GPoint point);
        void translate(int32 x, int32 y);
        void setRotate(double theta);
        void addRotate(double theta);
        void setAngle(double angle);
        void addAngle(double angle);
        double getAngle();
        void paint(Graphics g, Object canvasAngle, IntegerDimension dimension, int32 x, int32 y);
        Node toDom(CanvasDom canvasDom);
        GPoint removePoint();
        void addPoint(GPoint point);
        void mouseClicked(MouseEvent mouseEvent, int32 xPixelsPerCell, int32 yPixelsPerCell);
        void mouseEntered(MouseEvent mouseEvent);
        void mouseExited(MouseEvent mouseEvent);
        void mousePressed(MouseEvent mouseEvent, int32 xPixelsPerCell, int32 yPixelsPerCell);
        void mouseReleased(MouseEvent mouseEvent, int32 xPixelsPerCell, int32 yPixelsPerCell);
        void mouseDragged(MouseEvent mouseEvent, int32 xPixelsPerCell, int32 yPixelsPerCell);
        void mouseMoved(MouseEvent mouseEvent, int32 xPixelsPerCell, int32 yPixelsPerCell);
        void keyPressed(KeyEvent keyEvent);
        void keyReleased(KeyEvent keyEvent);
        void keyTyped(KeyEvent keyEvent);
        GraphicItemInterface duplicate();
    }
}

