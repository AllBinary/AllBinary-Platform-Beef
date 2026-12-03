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

    public class PointsDomUtil
    {
        public String LINES;
        public String POINTONE;
        public String POINTTWO;
        public String ROTATEDPOINTONE;
        public String ROTATEDPOINTTWO;
        public String LINE;
        public static PointsDomUtil instance;

        static this()
        {
            PointsDomUtil.instance = new PointsDomUtil();
        }

        public this()
        {
            this.jfields_PointsDomUtil();
        }

        public void jfields_PointsDomUtil()
        {
            this.LINES = "lines";
            this.POINTONE = "pointOne";
            this.POINTTWO = "pointTwo";
            this.ROTATEDPOINTONE = "rotatedPointOne";
            this.ROTATEDPOINTTWO = "rotatedPointTwo";
            this.LINE = "line";
        }
    

        public static PointsDomUtil getInstance()
        {
        return PointsDomUtil.instance;
        }
    

        public virtual Node toDom(CanvasDom canvasDom, BasicArrayList pointVector)
        {
        BasicArrayList tempPointVector = PointsUtil.getInstance().doTransforms(pointVector, JR.boxDouble(canvasDom.getAngle()), PointFactory.getInstance().createXY(canvasDom.getDimension().getWidth(), canvasDom.getDimension().getHeight()));
        Document document = WorkAreaJPanel.getDocument();
        Node linesNode = ((Node)(Object)(document.createElement(this.LINES)));
        int32 size2 = tempPointVector.size();
        int32 size = pointVector.size();
        GPoint firstPoint = null;
        GPoint rotatedFirstPoint = null;
        int32 index = 0;
        if ((index < size) && (index < size2))
        {
            rotatedFirstPoint = ((GPoint)(Object)(tempPointVector.get(index)));
            firstPoint = ((GPoint)(Object)(pointVector.get(index)));
            index++;
        }
        while ((index < size) && (index < size2))
        {
            Node lineNode = ((Node)(Object)(document.createElement(this.LINE)));
            GPoint rotatedSecondPoint = ((GPoint)(Object)(tempPointVector.get(index)));
            GPoint secondPoint = ((GPoint)(Object)(pointVector.get(index)));
            Node pointOneNode = this.getPointNode(firstPoint, this.POINTONE);
            Node pointTwoNode = this.getPointNode(secondPoint, this.POINTTWO);
            Node rotatedPointOneNode = this.getPointNode(rotatedFirstPoint, this.ROTATEDPOINTONE);
            Node rotatedPointTwoNode = this.getPointNode(rotatedSecondPoint, this.ROTATEDPOINTTWO);
            lineNode.appendChild(pointOneNode);
            lineNode.appendChild(pointTwoNode);
            lineNode.appendChild(rotatedPointOneNode);
            lineNode.appendChild(rotatedPointTwoNode);
            firstPoint = secondPoint;
            rotatedFirstPoint = rotatedSecondPoint;
            linesNode.appendChild(lineNode);
            index++;
        }
        return linesNode;
        }
    

        public Node getPointNode(GPoint point, String pointName)
        {
        Document document = WorkAreaJPanel.getDocument();
        Node pointNode = ((Node)(Object)(document.createElement(pointName)));
        Node xNode = ((Node)(Object)(document.createElement(PositionStrings.getInstance().X)));
        Node xTextNode = ((Node)(Object)(document.createTextNode(JInteger.toString(point.getX()))));
        xNode.appendChild(xTextNode);
        Node yNode = ((Node)(Object)(document.createElement(PositionStrings.getInstance().Y)));
        Node yTextNode = ((Node)(Object)(document.createTextNode(JInteger.toString(point.getY()))));
        yNode.appendChild(yTextNode);
        pointNode.appendChild(xNode);
        pointNode.appendChild(yNode);
        return pointNode;
        }
    }
}

