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

    public class SVGAsJSONSimpleLoader
    {
        public GraphicsStrings graphicsStrings;
        public ShapeTypeFactory shapeTypeFactory;
        public String KEY_SVG;
        public String KEY_X1;
        public String KEY_Y1;
        public String KEY_X2;
        public String KEY_Y2;
        public String KEY_CX;
        public String KEY_CY;
        public String KEY_R;
        public String KEY_X;
        public String KEY_Y;
        public String ERROR_PARSE_SVG_JSON;
        public String ERROR_MISSING_KEY_PREFIX;
        public String ERROR_INVALID_NUMBER_PREFIX;
        public String ERROR_EXPECTED_OBJECT_PREFIX;
        public int32[][] EMPTY_POINTS;
        public int32[] SHAPE_SEPARATOR;
        public int32 CIRCLE_SEGMENTS;
        public static SVGAsJSONSimpleLoader instance;

        static this()
        {
            SVGAsJSONSimpleLoader.instance = new SVGAsJSONSimpleLoader();
        }

        public this()
        {
            this.jfields_SVGAsJSONSimpleLoader();
        }

        public void jfields_SVGAsJSONSimpleLoader()
        {
            this.graphicsStrings = GraphicsStrings.getInstance();
            this.shapeTypeFactory = ShapeTypeFactory.getInstance();
            this.KEY_SVG = "svg";
            this.KEY_X1 = "x1";
            this.KEY_Y1 = "y1";
            this.KEY_X2 = "x2";
            this.KEY_Y2 = "y2";
            this.KEY_CX = "cx";
            this.KEY_CY = "cy";
            this.KEY_R = "r";
            this.KEY_X = PositionStrings.getInstance().X;
            this.KEY_Y = PositionStrings.getInstance().Y;
            this.ERROR_PARSE_SVG_JSON = "Unable to parse SVG JSON";
            this.ERROR_MISSING_KEY_PREFIX = "Missing key: ";
            this.ERROR_INVALID_NUMBER_PREFIX = "Invalid number for key: ";
            this.ERROR_EXPECTED_OBJECT_PREFIX = "Expected object for: ";
            this.EMPTY_POINTS = PrimitiveIntUtil.getTwoDimensionalArrayInstance();
            this.SHAPE_SEPARATOR = new int32[] (1000, 1000);
            this.CIRCLE_SEGMENTS = 16;
        }
    

        public static SVGAsJSONSimpleLoader getInstance()
        {
        return SVGAsJSONSimpleLoader.instance;
        }
    

        public virtual int32[][] load(String svgAsJson)
        {
        if (svgAsJson == null)
        {
            return this.EMPTY_POINTS;
        }
        {
            JSONObject root = new JSONObject(svgAsJson);
            Object svgValue = root.opt(this.KEY_SVG);
            JSONObject svg = ((svgValue == null) ? (root) : (this.asObject(svgValue, this.KEY_SVG)));
            BasicArrayList pointVector = new BasicArrayListD();
            Object[] objectArray = svg.keysAsArray();
            int32 size = ((int32)objectArray.Count);
            for (int32 index = 0; index < size; index++)
            {
                String key = ((String)(Object)(objectArray[index]));
                Object value = svg.opt(key);
                if (JString.equals(this.shapeTypeFactory.KEY_LINE, key))
                {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.LINE);
                }
                else if (JR.equals(this.shapeTypeFactory, key))
                {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.CIRCLE);
                }
                else if (JString.equals(this.shapeTypeFactory.KEY_RECT, key) || JString.equals(this.shapeTypeFactory.KEY_RECTANGLE, key))
                {
                    this.addShapes(pointVector, value, this.shapeTypeFactory.RECTANGLE);
                }
            }
            return this.toPoints(pointVector);
        }
        if (JR.jcatching)
        {
            JSONException e = (JSONException)(JR.jcaught);
            { JR.Throw(new JIllegalArgumentException(this.ERROR_PARSE_SVG_JSON, e)); return default; }
        }
        }
    

        public void addShapes(BasicArrayList pointVector, Object value, ShapeType shapeType)
        {
        if ((value is JSONArray))
        {
            JSONArray array = ((JSONArray)(Object)(value));
            int32 size = array.length();
            for (int32 index = 0; index < size; index++)
            {
                this.addShape(pointVector, array.opt(index), shapeType);
            }
        }
        else
        {
            this.addShape(pointVector, value, shapeType);
        }
        }
    

        public void addShape(BasicArrayList pointVector, Object value, ShapeType shapeType)
        {
        JSONObject shape = this.asObject(value, shapeType.getName());
        if (JR.same(shapeType, this.shapeTypeFactory.LINE))
        {
            this.addLine(pointVector, shape);
        }
        else if (JR.same(shapeType, this.shapeTypeFactory.CIRCLE))
        {
            this.addCircle(pointVector, shape);
        }
        else
        {
            this.addRectangle(pointVector, shape);
        }
        }
    

        public void addLine(BasicArrayList pointVector, JSONObject line)
        {
        this.addPoint(pointVector, this.readInt(line, this.KEY_X1), this.readInt(line, this.KEY_Y1));
        this.addPoint(pointVector, this.readInt(line, this.KEY_X2), this.readInt(line, this.KEY_Y2));
        this.addSeparator(pointVector);
        }
    

        public void addCircle(BasicArrayList pointVector, JSONObject circle)
        {
        int32 cx = this.readInt(circle, this.KEY_CX);
        int32 cy = this.readInt(circle, this.KEY_CY);
        int32 radius = this.readInt(circle, this.KEY_R);
        for (int32 index = 0; index <= this.CIRCLE_SEGMENTS; index++)
        {
            double angle = ((JMath.PI * 2.0) * index) / this.CIRCLE_SEGMENTS;
            int32 x = ((int32)(JMath.round(cx + (JMath.cos(angle) * radius))));
            int32 y = ((int32)(JMath.round(cy + (JMath.sin(angle) * radius))));
            this.addPoint(pointVector, x, y);
        }
        this.addSeparator(pointVector);
        }
    

        public void addRectangle(BasicArrayList pointVector, JSONObject rectangle)
        {
        int32 x = this.readInt(rectangle, this.KEY_X, 0);
        int32 y = this.readInt(rectangle, this.KEY_Y, 0);
        int32 width = this.readInt(rectangle, this.graphicsStrings.WIDTH);
        int32 height = this.readInt(rectangle, this.graphicsStrings.HEIGHT);
        this.addPoint(pointVector, x, y);
        this.addPoint(pointVector, x + width, y);
        this.addPoint(pointVector, x + width, y + height);
        this.addPoint(pointVector, x, y + height);
        this.addPoint(pointVector, x, y);
        this.addSeparator(pointVector);
        }
    

        public void addPoint(BasicArrayList pointVector, int32 x, int32 y)
        {
        pointVector.add(new int32[] (x, y));
        }
    

        public void addSeparator(BasicArrayList pointVector)
        {
        pointVector.add(new int32[] (this.SHAPE_SEPARATOR[0], this.SHAPE_SEPARATOR[1]));
        }
    

        public int32 readInt(JSONObject anyType, String key)
        {
        Object value = anyType.get(key);
        if (value == null)
        {
            { JR.Throw(new JIllegalArgumentException(JR.cat(JR.str(this.ERROR_MISSING_KEY_PREFIX), JR.str(key)))); return default; }
        }
        return this.toInt(value, key);
        }
    

        public int32 readInt(JSONObject anyType, String key, int32 defaultValue)
        {
        {
            if (anyType.has(key))
            {
                Object value = anyType.get(key);
                return this.toInt(value, key);
            }
        }
        if (JR.jcatching)
        {
            JException e = (JException)(JR.jcaught);
            e.printStackTrace();
        }
        return defaultValue;
        }
    

        public int32 toInt(Object value, String key)
        {
        if ((value is Object))
        {
            return ((int32)(JMath.round(JR.doubleValue((((Object)(value)))))));
        }
        if ((value is String))
        {
            return ((int32)(JMath.round(JDouble.parseDouble(((String)(Object)(value))))));
        }
        { JR.Throw(new JIllegalArgumentException(JR.cat(JR.str(this.ERROR_INVALID_NUMBER_PREFIX), JR.str(key)))); return default; }
        }
    

        public JSONObject asObject(Object value, String name)
        {
        if ((value is JSONObject))
        {
            return ((JSONObject)(Object)(value));
        }
        { JR.Throw(new JIllegalArgumentException(JR.cat(JR.str(this.ERROR_EXPECTED_OBJECT_PREFIX), JR.str(name)))); return default; }
        }
    

        public int32[][] toPoints(BasicArrayList pointVector)
        {
        if (pointVector.size() == 0)
        {
            return this.EMPTY_POINTS;
        }
        int32[][] points = JR.newArray2<int32>(pointVector.size(), 2);
        for (int32 index = 0; index < pointVector.size(); index++)
        {
            int32[] point = ((int32[])(Object)(pointVector.get(index)));
            points[index] = point;
        }
        return points;
        }
    

        public static void main(String[] args)
        {
        String svgAsJson = JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat(JR.cat("{\"svg\": {\n", "    \"rect\": {\n"), "        \"width\": 20,\n"), "        \"fill\": \"#008c00\",\n"), "        \"height\": 20\n"), "    },\n"), "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n"), "    \"width\": 20,\n"), "    \"height\": 20\n"), "}}\n");
        int32[][] points = SVGAsJSONSimpleLoader.getInstance().load(svgAsJson);
        StringMaker stringBuilder = new StringMaker();
        int32 size = ((int32)points.Count);
        for (int32 index = 0; index < size; index++)
        {
            int32 size2 = ((int32)points[index].Count);
            for (int32 index2 = 0; index2 < size2; index2++)
            {
                stringBuilder.appendint(((int32)(points[index][index2])));
                stringBuilder.append_(CommonSeps.getInstance().COMMA);
            }
        }
        JSystem.out_.println(JR.toString(stringBuilder));
        }
    }
}

