// Generated Code Do Not Modify
namespace AllBinary
{

    public class PolygonRasterizer
    {
        public static PolygonRasterizer instance;

        static this()
        {
            PolygonRasterizer.instance = new PolygonRasterizer();
        }

        public this()
        {
        }
    

        public static PolygonRasterizer getInstance()
        {
        return PolygonRasterizer.instance;
        }
    

        public virtual int32[] getPixelBuffer(String svgPath, int32[] pathX, int32[] pathY, int32[] pixelBuffer, int32 width, int32 height)
        {
        int32 pointCount = PathParser.parsePath(svgPath, pathX, pathY, ((int32)pathX.Count));
        for (int32 i = 0; i < ((int32)pixelBuffer.Count); i++)
        {
            pixelBuffer[i] = (int32)0xFFFFFFFF;
        }
        PolygonRasterizer.getInstance().fillPolygon(pathX, pathY, pointCount, pixelBuffer, width, height, (int32)0xFFFF00FF);
        return pixelBuffer;
        }
    

        public virtual void fillPolygon(int32[] polyX, int32[] polyY, int32 numPoints, int32[] buffer, int32 width, int32 height, int32 colorRGB)
        {
        if (numPoints < 3)
        {
            return;
        }
        FixedPoint fixedPoint = FixedPoint.getInstance();
        int32[] x = new int32[numPoints];
        int32[] y = new int32[numPoints];
        int32 minY = height;
        int32 maxY = 0;
        for (int32 i = 0; i < numPoints; i++)
        {
            x[i] = fixedPoint.toInt(polyX[i]);
            y[i] = fixedPoint.toInt(polyY[i]);
            if (y[i] < minY)
            {
                minY = y[i];
            }
            if (y[i] > maxY)
            {
                maxY = y[i];
            }
        }
        if (minY < 0)
        {
            minY = 0;
        }
        if (maxY >= height)
        {
            maxY = height - 1;
        }
        int32[] scanlineX = new int32[numPoints];
        for (int32 scanY = minY; scanY <= maxY; scanY++)
        {
            int32 intersectCount = 0;
            for (int32 i = 0; i < numPoints; i++)
            {
                int32 next = (i + 1) % numPoints;
                int32 x1 = x[i];
                int32 y1 = y[i];
                int32 x2 = x[next];
                int32 y2 = y[next];
                if (((y1 < scanY) && (y2 >= scanY)) || ((y2 < scanY) && (y1 >= scanY)))
                {
                    if (y2 != y1)
                    {
                        int32 interX = x1 + (((scanY - y1) * (x2 - x1)) / (y2 - y1));
                        scanlineX[intersectCount++] = interX;
                    }
                }
            }
            for (int32 i = 0; i < (intersectCount - 1); i++)
            {
                for (int32 j = i + 1; j < intersectCount; j++)
                {
                    if (scanlineX[i] > scanlineX[j])
                    {
                        int32 temp = scanlineX[i];
                        scanlineX[i] = scanlineX[j];
                        scanlineX[j] = temp;
                    }
                }
            }
            for (int32 i = 0; i < intersectCount; i += 2)
            {
                if ((i + 1) >= intersectCount)
                {
                    break;
                }
                int32 startX = scanlineX[i];
                int32 endX = scanlineX[i + 1];
                if (startX < 0)
                {
                    startX = 0;
                }
                if (endX >= width)
                {
                    endX = width - 1;
                }
                int32 rowOffset = scanY * width;
                for (int32 pixelX = startX; pixelX <= endX; pixelX++)
                {
                    buffer[rowOffset + pixelX] = colorRGB;
                }
            }
        }
        }
    

        public virtual void main(String[] args)
        {
        int32 width = 100;
        int32 height = 100;
        int32[] pathX = new int32[200];
        int32[] pathY = new int32[200];
        int32[] pixelBuffer = new int32[width * height];
        String svgPath = "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z";
        PolygonRasterizer.getInstance().getPixelBuffer(svgPath, pathX, pathY, pixelBuffer, width, height);
        }
    }
}

